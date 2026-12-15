# A balanced cyclic four-coloring without a rainbow progression of length four

## Original statement

For some positive integer $m$, there is a four-coloring of $\mathbb{Z}_{4m}$ in which each color occurs exactly $m$ times and no four-term arithmetic progression has four distinct colors.

## Source or original work

David Conlon, Veselin Jungić and Radoš Radoičić constructed this coloring. The submitting team checked their example independently in Lean.

## Definitions and assumptions

Arithmetic is cyclic. The common difference is a nonzero residue. The four positions must have pairwise distinct colors. The modulus is four times a positive integer.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Rainbow AP(4) in an almost equinumerous coloring

https://web.archive.org/web/20240719014255id_/http://www.openproblemgarden.org/op/rainbow_ap_4_in_an_almost_equinumerous_coloring

File SHA-256: e49771562710809194f962f8c85b00ab72e947d906c86f24dfd1958496a88aec

Open Problem Garden, node 478, Discussion, first paragraph [CJR]

It is known that there are equinumerous colorings of $ \mathbb{Z}_{4m} $ (i.e. colorings of $ \mathbb{Z}_{4m} $ for some $ m $ such that each color occurs $ m $ times) within which we cannot find rainbow arithmetic progressions of length $ 4 $. ([CJR])
