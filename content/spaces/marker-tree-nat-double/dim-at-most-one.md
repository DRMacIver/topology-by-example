---
value: true
status: lean
lean: TopologyByExample.MarkerNat.MarkerDoubleNat.dimAtMostOneSpace
---
## Proof

The [proof for the rigid tree over $\mathbb{N}$](../marker-tree-nat-rigid/dim-at-most-one.md) shows that $W = A \cup B$ with $A$ and $B$ zero-dimensional. So $W \times \{0, 1\} = (A \times \{0, 1\}) \cup (B \times \{0, 1\})$, again a union of two zero-dimensional sets. Adding $p$ to the image under $F$ of the first keeps it zero-dimensional, by the [countable closed sum theorem](../../theorems/zero-dimensional-countable-closed-sum.md) applied to $\{p\}$ and the parts at distance at least $1/n$ from $p$. So $X$ is a separable metric union of two zero-dimensional subspaces. Each has a [pairwise disjoint open refinement](../../theorems/zero-dimensional-disjoint-neighbourhoods.md) of a given finite open cover, and the two families give a shrinking in which every point lies in at most two sets. Hence $\dim X \le 1$. $\blacksquare$
