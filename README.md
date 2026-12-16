# 記録

Repository for Historical Documents.

This is a central place for me to store documents that are useful for personal
reasons, if useful at all. Mostly about books I’ve read or plan to read. All
the non-literary stuff has been pushed into [other](other).

## Books

I keep my
[Goodreads Profile](https://www.goodreads.com/user/show/6142552-michael-daines)
up to date with books and graphic novels I’ve read and when. I also track
books and nonfiction graphic novels at
[StoryGraph](https://app.thestorygraph.com/stats/daines), where I try to
accurately track format. I track individual comics and some graphic novels at
[League of Comic Geeks](https://leagueofcomicgeeks.com/profile/daines/collection).

And, I track it all myself here:

* [2026](2026-reading.md)
* [2026 Graphic Novels](2026-graphic-novels.md)

Older reading records (started in 2023):

* [2025](2025-reading.md) and [2025 Graphic Novels](2025-graphic-novels.md)
* [2024](2024-reading.md)
* [2023](2023-reading.md)

### Awards

I use literary awards to guide some of my reading choices. To that end, I keep
track of which award-winning books I’ve read in the following files.

* [Booker Prize](booker-prize.md)
* [British Fantasy Award](british-fantasy-award.md)
* [Andrew Carnegie Medal for Excellence](andrew-carnegie-medal-for-excellence.md)
* [Arthur C. Clarke Award](arthur-c-clarke-award.md)
* [Dublin Literary Award](dublin-literary-award.md)
* [Golden Poppy Book Award](golden-poppy-book-award.md)
* [Hugo Award](hugo-award.md)
* [Ignyte Award](ignyte-award.md)
* [Kirkus Prize](kirkus-prize.md)
* [Locus Award](locus-award.md)
* [Mythopoeic Awards](mythopoeic-award.md)
* [National Book Award](national-book-award.md)
* [Nebula Award](nebula-award.md)
* [Nobel Prize in Literature](nobel-prize-in-literature.md)
* [Nommo Award](nommo-award.md)
* [Ohioana Book Award](ohioana-book-award.md)
* [Pulitzer Prize](pulitzer-prize.md)
* [Ursula K. Le Guin Prize](ursula-k-le-guin-prize.md)
* [Walter Scott Prize](walter-scott-prize.md)
* [Women’s Prize](womens-prize.md)
* [World Fantasy Award](world-fantasy-award.md)

Not awards, but lists I’d like to read more of.

* [The Atlantic’s Great American Novels](great-american-novels.md)
* [Guardian’s 100 Best Novels of All Time](guardian-100-best-novels-of-all-time.md)
* [NYT’s Best Books of 21st Century](nyt-100-best-21st-century.md)

### Around the World

I try to read books from different countries, and that’s tracked in
[Countries Read](countries-read.md). I also have a profile at
[Read Around the World Challenge](https://readaroundtheworldchallenge.com/profile/daines).

### Authors

Tracking favorite authors I’d like to read more of.

* [James Baldwin](author/baldwin.md)
* [Octavia Butler](author/butler.md)
* [Becky Chambers](author/chambers.md)
* [Kazuo Ishiguro](author/ishiguro.md)
* [N. K. Jemisin](author/jemisin.md)
* [Claire Keegan](author/keegan.md)
* [Barbara Kingsolver](author/kingsolver.md)
* [Ursula K. Le Guin](author/le-guin.md)
* [Yoon Ha Lee](author/lee.md)
* [China Miéville](author/miéville.md)
* [Walter Mosley](author/mosley.md)
* [Victor Serge](author/serge.md)
* [Adrian Tchaikovsky](author/tchaikovsky.md)
* [B. Traven](author/traven.md)
* [Nghi Vo](author/vo.md)
* [Martha Wells](author/wells.md)
* [Richard Wright](author/wright.md)

### TBR

I have an overly long (> 900) “To Be Read” pile that I’ve broken down by
format and sorted by ratings. I also have
[scripts](https://github.com/defndaines/dal/tree/main/gr) for maintaining
these lists and searching for new entries.

* [Audiobooks](data/audiobooks.md) if the books are available on audio, either
  through the library (Libby and Hoopla) or Audible.
* [“Eye” Books](data/eyebooks.md) if the books are available in print or
  electronically through the library, or if the books aren’t available in any
  other format. If I own a copy, it is marked with `[own]`. Otherwise, I will
  buy or request from the library when I’m ready to read them.

I have a wishlist at
[Bookshop.org](https://bookshop.org/wishlists/e95d485f4528665e47e9a95cf22e759f741ae69d).
I track more obscure and hard-to-find books on
[Amazon](https://www.amazon.com/hz/wishlist/ls/2B071NDZWAZPX).

## Film

I also keep track of related awards for film and television, as well as a list
of [countries](film/countries-watched.md) I’ve seen movies from.

* [Hugo Award](film/hugo-award.md)
* [Nebula Award](film/nebula-award.md)

## Maintenance

The [lib](lib) directory contains scripts, including a git hook for ensuring
that staged files are properly formed before committing.
```shell
root=$(pwd)
ln -sf ${root}/lib/pre-commit ${root}/.git/hooks
```

The hook validates award counts, root-level `YYYY-reading.md` and
`YYYY-graphic-novels.md` logs, and the two TBR tables under `data/`. In log
and TBR tables, rows must have leading and trailing pipes. After the header,
only table rows and blank lines are allowed.
