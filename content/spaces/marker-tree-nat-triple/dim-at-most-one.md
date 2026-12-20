---
value: true
status: lean
lean: TopologyByExample.MarkedSheets.MarkerTripleNat.dimAtMostOneSpace
---
## Proof

The [tree over the natural numbers](../marker-tree-nat-rigid/dim-at-most-one.md) has a cover $W=A\cup B$ by two zero-dimensional subspaces. Their products with $I$ are again zero-dimensional, since each sheet is clopen in the puncture. The image $q(A\times I)$ remains zero-dimensional on adjoining $p$. In this enlarged subspace use the [countable closed sum theorem](../../theorems/zero-dimensional-countable-closed-sum.md) with the singleton $\{p\}$ and the closed sets of points at distance at least $1/m$ from $p$ for positive integers $m$.

For a finite open cover of $X$, each of the two zero-dimensional subspaces now has a [disjoint family of open neighbourhoods](../../theorems/zero-dimensional-disjoint-neighbourhoods.md) covering it and refining the given cover. Combining the two families and grouping sets by their assigned cover member gives a shrinking of multiplicity at most two. $\blacksquare$
