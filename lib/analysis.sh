# shellcheck shell=bash

# 2026 Reading

## Total Book Count

books=$(tail -n +8 2026-reading.md| wc -l| tee /dev/tty)

gn_total=$(tail -n +8 2026-graphic-novels.md| wc -l| tee /dev/tty)

total=$(cat <(tail -n +8 2026-reading.md) <(tail -n +8 2026-graphic-novels.md)| wc -l| tee /dev/tty)

## Authors

tail -n +8 2026-reading.md| cut -d \| -f 3| sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'|
  sort| uniq -c| sort -n

tail -n +8 2026-reading.md| cut -d \| -f 3| sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'|
  sort| uniq -c| sort -n| grep -v " 1 "

{ tail -n +8 2026-reading.md; tail -n +8 2026-graphic-novels.md; }| cut -d \| -f 3|
  sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'| sort| uniq -c| sort -n

{ tail -n +8 2026-reading.md; tail -n +8 2026-graphic-novels.md; }| cut -d \| -f 3|
  sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'| sort| uniq -c| sort -n| grep -v " 1 "

# Normalize initials ("N. K." vs "N.K.") by dropping spaces after periods.
reading_normalized=$(sed 's/\. /./g' 2026-reading.md)
for author in author/*.md; do
  name=$(head -1 "${author}"| sed 's/# //')
  count=$(grep -cF "$(sed 's/\. /./g' <<< "${name}") |" <<< "${reading_normalized}")
  echo "${name}: ${count}"
done

### Page counts by author (pages, then number of books; min = minimum books)

# Initials are normalized ("N. K." vs "N.K.") so spellings are counted together.
author_pages='
  {
    n = split($3, names, /, /)
    for (i = 1; i <= n; i++) {
      a = names[i]; gsub(/^ +| +$/, "", a)
      key = a; gsub(/\. /, ".", key)
      if (!(key in shown)) shown[key] = a
      books[key]++; pages[key] += $8
    }
  }
  END {
    for (k in books)
      if (books[k] >= min)
        printf "%5d pages %2d books  %s\n", pages[k], books[k], shown[k]
  }'

# 2026-reading.md: all authors
tail -n +8 2026-reading.md| awk -F\| -v min=1 "${author_pages}"| sort -n

# 2026-reading.md: authors with 2+ books
tail -n +8 2026-reading.md| awk -F\| -v min=2 "${author_pages}"| sort -n

# Including graphic novels: all authors
{ tail -n +8 2026-reading.md; tail -n +8 2026-graphic-novels.md; }|
  awk -F\| -v min=1 "${author_pages}"| sort -n

# Including graphic novels: authors with 2+ books
{ tail -n +8 2026-reading.md; tail -n +8 2026-graphic-novels.md; }|
  awk -F\| -v min=2 "${author_pages}"| sort -n

## Publication Year

### Books older than ~10 year

old=$(tail -n +8 2026-reading.md| cut -d \| -f 4| awk '$1+0 <= 2016'| wc -l)
echo "$old ($((old * 100 / books))%)"

### Books from last year (roughly)

recent=$(grep -c '| 202[56]' 2026-reading.md)
echo "$recent ($((recent * 100 / books))%)"

## Countries

tail -n +8 2026-reading.md| cut -d \| -f 5| sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'|
  sort| uniq -c| sort -n

tail -n +8 2026-reading.md| cut -d \| -f 5| sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'|
  sort| uniq -c| grep -v " 1 "| sort -nr| head

tail -n +8 2026-graphic-novels.md| cut -d \| -f 5| sed 's/, /\n/g'|
  sed 's/^ *//; s/ *$//'| sort| uniq -c| sort -n

tail -n +8 2026-graphic-novels.md| cut -d \| -f 5| sed 's/, /\n/g'|
  sed 's/^ *//; s/ *$//'| sort| uniq -c| grep -v " 1 "| sort -nr|
  head

cut -d \| -f 5 <(tail -n +8 2026-reading.md) <(tail -n +8 2026-graphic-novels.md)|
  sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'| sort| uniq -c| grep -v " 1 "| sort -nr| head

### Show ten most populous countries from which I haven’t yet read a book
grep '\[ ]' countries-read.md| head| sed 's/- \[ ] \([^:]*\).*/\1/'

### Filter out the major English-native countries.

tail -n +8 2026-reading.md| cut -d \| -f 5| sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'|
  grep -v "U\."| grep -v Canada| grep -v Australia| sort -u

tail -n +8 2026-reading.md| cut -d \| -f 5| sed 's/, /\n/g'| sed 's/^ *//; s/ *$//'|
  grep -v "U\."| grep -v Canada| grep -v Australia| grep -v Ireland| sort|
  uniq -c| sort -nr| head

### Count of non-U.S/U.K./Canada/Australia work

tail -n +8 2026-reading.md| grep -v Canada| grep -v Australia| grep -v Ireland| grep -vc "U\.[SK]\."

## Genres

### Fiction count

fiction=$(tail -n +8 2026-reading.md| grep -vc "nonfiction")
echo "$fiction ($((fiction * 100 / books))%)"

gn_fiction=$(tail -n +8 2026-graphic-novels.md| grep -vc "nonfiction")
echo "$gn_fiction ($((gn_fiction * 100 / gn_total))%)"

### Nonfiction count

nonfiction=$(tail -n +8 2026-reading.md| grep -c "nonfiction")
echo "$nonfiction ($((nonfiction * 100 / books))%)"

gn_nonfiction=$(tail -n +8 2026-graphic-novels.md| grep -c "nonfiction")
echo "$gn_nonfiction ($((gn_nonfiction * 100 / gn_total))%)"

### Genre full list

tail -n +8 2026-reading.md| cut -d \| -f 9| sed 's/,/\n/g'| awk '{$1=$1};1'|
  sort| uniq -c

tail -n +8 2026-graphic-novels.md| cut -d \| -f 9| sed 's/,/\n/g'|
  awk '{$1=$1};1'| sort| uniq -c

cut -d \| -f 9 <(tail -n +8 2026-reading.md) <(tail -n +8 2026-graphic-novels.md)|
  sed 's/,/\n/g'| awk '{$1=$1};1'| sort| uniq -c

cut -d \| -f 9 <(tail -n +8 2026-reading.md) <(tail -n +8 2026-graphic-novels.md)|
  sed 's/,/\n/g'| awk '{$1=$1} !/^[A-Z]/'| sort| uniq -c

### Average rating by tag (threshold defaults to 3 books; -x excludes graphic novels)

lib/average-rating-by-tag.sh

lib/average-rating-by-tag.sh -t 1

lib/average-rating-by-tag.sh -x

### Most common genres

tail -n +8 2026-reading.md| cut -d \| -f 9| sed 's/,/\n/g'|
  awk '{$1=$1};1'| sort| uniq -c|
  grep -v -e reread -e novella -e "short stor" -e "Hugo finalist" -e nonfiction|
  sort -nr| head

tail -n +8 2026-graphic-novels.md| cut -d \| -f 9| sed 's/,/\n/g'|
  awk '{$1=$1};1'| sort| uniq -c| grep -v nonfiction| sort -nr| head

cut -d \| -f 9 <(tail -n +8 2026-reading.md) <(tail -n +8 2026-graphic-novels.md)|
  sed 's/,/\n/g'| awk '{$1=$1};1'| sort| uniq -c|
  grep -v -e reread -e novel -e "short stor" -e "Hugo Award Finalist" -e nonfiction|
  sort -nr| head

## Formats

tail -n +8 2026-reading.md| cut -d \| -f 7| sed 's/,/\n/g'| awk '{$1=$1};1'| sort| uniq -c|
  awk -v total="$books" '{printf "%4d %s (%d%%)\n", $1, $2, $1*100/total}'

tail -n +8 2026-graphic-novels.md| cut -d \| -f 7| sed 's/,/\n/g'| awk '{$1=$1};1'| sort| uniq -c|
  awk -v total="$gn_total" '{printf "%4d %s (%d%%)\n", $1, $2, $1*100/total}'

tail -n +8 2026-reading.md| awk -F'|' -v total="$books" '{
    t = $9
    if (t ~ /short stor/) f = "short story"
    else if (t ~ /novelette/) f = "novelette"
    else if (t ~ /novella/) f = "novella"
    else f = "novel"
    count[f]++
  }
  END {
    for (f in count)
      printf "%4d %s (%d%%)\n", count[f], f, count[f]*100/total
  }' | sort -rn

## Ratings

tail -n +8 2026-reading.md| cut -d \| -f 6| sort -n| uniq -c

tail -n +8 2026-reading.md| cut -d \| -f 6| awk '{s+=$1}END{print "average:",s/NR}' RS="\n"

tail -n +8 2026-graphic-novels.md| cut -d \| -f 6| sort -n| uniq -c

tail -n +8 2026-graphic-novels.md| cut -d \| -f 6| awk '{s+=$1}END{print "average:",s/NR}' RS="\n"

cut -d \| -f 6 <(tail -n +8 2026-reading.md) <(tail -n +8 2026-graphic-novels.md)|
  awk '{s+=$1}END{print "average:",s/NR}' RS="\n"

### 5.0 Books

grep " 5.0 " 2026-reading.md| cut -d \| -f 2-3

grep " 5.0 " 2026-graphic-novels.md| cut -d \| -f 2-3

## Page Count

tail -n +8 2026-reading.md| cut -d \| -f 8| sort -n

tail -n +8 2026-reading.md| cut -d \| -f 8|
  awk '{s+=$1}END{print "average:",s/NR}' RS="\n"

tail -n +8 2026-graphic-novels.md| cut -d \| -f 8| sort -n

tail -n +8 2026-graphic-novels.md| cut -d \| -f 8|
  awk '{s+=$1}END{print "average:",s/NR}' RS="\n"

## Sort in context (e.g., rating [6] or pages [8])

tail -n +8 2026-reading.md| sort -t\| -k 6 -n

tail -n +8 2026-reading.md| sort -t\| -k 8 -n

# Awards

## What Awards Have Not Yet Been Awarded this Year

grep -F -v -f <(grep -l "$(date +%Y)" -- *.md; grep -l "$(($(date +%Y)-1))" nebula-award.md) <(ls -- *{award,medal,prize}*.md)

## Other awards (for loop audits)

grep "^Count:" ./*{award,medal,prize}*.md

### Awards by Year
for award in *{award,medal,prize}*.md; do
  head -1 "${award}"
  grep 2025 "${award}"
done

### Audit Count Values
for award in akutagawa-prize.md andrew-carnegie-medal-for-excellence.md \
  arthur-c-clarke-award.md booker-prize.md british-fantasy-award.md \
  dublin-literary-award.md golden-poppy-book-award.md hugo-award.md \
  ignyte-award.md kirkus-prize.md locus-award.md mythopoeic-award.md \
  national-book-award.md nebula-award.md nobel-prize-in-literature.md \
  nommo-award.md ohioana-book-award.md pulitzer-prize.md \
  ursula-k-le-guin-prize.md walter-scott-prize.md  womens-prize.md \
  world-fantasy-award.md; do
  head -1 "${award}"
  rg "^Count" "${award}"
  rg -c '\[x\]' "${award}"
done

### What Percentage of Award Books Have I Read?
for award in *{award,medal,prize}*.md great-american-novels.md; do
  name=$(rg -m1 '^#' "${award}"| sed 's/^# //')
  count=$(rg "^Count:" "${award}"| sed 's/Count: //')
  total=$(rg -c "^- \[" "${award}")
  pct=$((count * 100 / total))
  printf "%3d%% (%d/%d) %s\n" "$pct" "$count" "$total" "$name"
done| sort -rn

### Analysis of individual awards when there are different categories.
for award in *{award,medal,prize}*.md; do
  if grep -q "##" "${award}"; then
    head -1 "${award}"
    # shellcheck disable=SC2207
    lines=($(grep -n "^## " "${award}"| sed 's/:.*//'))
    for i in $(seq ${#lines[@]}); do
      if [[ $i -eq "${#lines[@]}" ]]; then
        until="\$"
      else
        until=${lines[$((i + 1))]}
      fi
      sed -n "${lines[i]},${lines[i]}p" "${award}"
      count=$(sed -n "${lines[i]},${until}p" "${award}"| grep -c '\[x\]')
      total=$(sed -n "${lines[i]},${until}p" "${award}"| grep -c '^- \[')
      pct=$((count * 100 / total))
      echo " ${count} (${pct}% of ${total})"
    done
    echo ""
  fi
done

## Yearly (since 2025) Analysis

git diff 355bef7 countries-read.md

### Just the new countries
git diff 355bef7 countries-read.md | awk '
/^-- \[ \]/ {
  s = substr($0, 8); sub(/:.*$/, "", s); unchecked[s] = 1
}
/^\+- \[x\]/ {
  s = substr($0, 8); sub(/:.*$/, "", s); checked[s] = 1
}
END {
  for (c in checked)
    if (c in unchecked)
      print c
    }
'| sort

### Award Counts Changes

for f in [a-z]*.md; do
  head -1 "$f"
  git diff 355bef7 "$f"| grep "^[-+]Count:"
done

### Updates to File since a Given Date

git diff "$(git rev-list -n 1 --before="2026-05-01" HEAD -- 2026-reading.md)"..HEAD -- 2026-reading.md

## TBR Documents

### Tags

cut -d \| -f 8 data/audiobooks.md| sed 's/([^)]*)//g'| sed 's/,/\n/g'|
  awk '{$1=$1};1'| grep -v "\-\d\+$"| sort| uniq -c

cut -d \| -f 8 data/audiobooks.md| sed 's/([^)]*)//g'| sed 's/,/\n/g'|
  awk '{$1=$1};1'| grep -v "\-\d\+$"| sort| uniq -c|
  grep -v -e reread -e novella -e "\[own]" -e hoopla -e Audible| sort -n| tail

cut -d \| -f 7 data/eyebooks.md| sed 's/([^)]*)//g'| sed 's/,/\n/g'|
  awk '{$1=$1};1'| grep -v "\-\d\+$"| sort| uniq -c

cut -d \| -f 7 data/eyebooks.md| sed 's/([^)]*)//g'| sed 's/,/\n/g'|
  awk '{$1=$1};1'| grep -v "\-\d\+$"| sort| uniq -c| grep -v "\[own]"|
  grep -v ebook| sort -n| tail

cat <(cut -d \| -f 8 data/audiobooks.md) <(cut -d \| -f 7 data/eyebooks.md)|
  sed 's/([^)]*)//g'| sed 's/,/\n/g'| awk '{$1=$1};1'| grep -v "\-\d\+$"| sort|
  uniq -c

cat <(cut -d \| -f 8 data/audiobooks.md) <(cut -d \| -f 7 data/eyebooks.md)|
  sed 's/([^)]*)//g'| sed 's/,/\n/g'| awk '{$1=$1};1'| grep -v "\-\d\+$"| sort|
  uniq -c| grep -v -e reread -e novella -e "\[own]" -e ebook -e hoopla -e Audible|
  sort -n| tail

### 10 short books

sort -t \| -k 6 -n data/eyebooks.md| grep -v -e "| title" -e "| ---"|
  head| cut -d \| -f 2-6,8

sort -t \| -k 7 -n data/audiobooks.md| grep -v -e "| title" -e "| ---"|
  head| cut -d \| -f 2-7,9

### 10 long books

sort -t \| -k 6 -nr data/eyebooks.md| head -10| cut -d \| -f 2-6,8

sort -t \| -k 7 -nr data/audiobooks.md| head -10| cut -d \| -f 2-7,9

### 10 obscure books

sort -t \| -k 9 -n data/eyebooks.md| head -12| tail -10| cut -d \| -f 2-6,8-9

sort -t \| -k 10 -n data/audiobooks.md| head -12| tail -10| cut -d \| -f 2-7,9-10

### 10 popular books

sort -t \| -k 9 -nr data/eyebooks.md| head| cut -d \| -f 2-6,8

sort -t \| -k 10 -nr data/audiobooks.md| head| cut -d \| -f 2-7,9

### re-sort

(head -n 2 data/audiobooks.md && tail -n +3 data/audiobooks.md| sort -t \| -k 9 -rn) > data/tmp.md &&
  mv data/tmp.md data/audiobooks.md

(head -n 2 data/eyebooks.md && tail -n +3 data/eyebooks.md| sort -t \| -k 8 -rn) > data/tmp.md &&
  mv data/tmp.md data/eyebooks.md
