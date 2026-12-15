---
name: Oppositely coloured pairs with a common limiting height
order: 1
status: lean
lean: TopologyByExample.LayerPsi.track_exists
---
## Statement

For each [colouring](../index.md), a subsequence of the layers indexed
by its prefix codes admits a choice of adjacent points, first red and
then blue, whose heights converge to the same real number.

## Proof

In each such layer $d$ the first blue point of the finite row has
a red predecessor. The red heights have a convergent subsequence by
compactness of $[0,1]$. The layer indices are distinct natural numbers
so tend to infinity. The height difference $1/(d+1)$ tends to zero,
so the corresponding blue heights have the same limit. $\blacksquare$
