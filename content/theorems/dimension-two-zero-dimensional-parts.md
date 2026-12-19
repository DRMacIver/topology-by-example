---
name: A second countable metric space covered by two zero-dimensional sets has dimension at most one
kind: general
concerns: {properties: [metrizable, second-countable, zero-dimensional, dim-at-most-one]}
status: lean
lean: TopologyByExample.PolishSpaces.dimAtMostOne_of_union_two_zeroDimensional
---
## Statement

Let $X$ be a [second countable](../properties/second-countable.md)
metric space. If $X$ is the union of two
[zero-dimensional](../properties/zero-dimensional.md) subspaces,
it has [covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Fix a finite open cover $(U_i)$ of $X$. For either subspace $S$,
choose a countable clopen cover of $S$ refining the given cover,
using second countability. Subtract earlier members successively
to obtain disjoint clopen sets. Group these by the corresponding
$U_i$, obtaining a finite clopen partition $(C_i)$ of $S$ with
$C_i\subseteq U_i$ and allowing empty parts.

For each nonempty $C_i$, take the open subset of $U_i$ consisting
of points strictly closer to $C_i$ than to any other nonempty $C_j$.
It contains $C_i$ by relative closedness of the other parts. These
open sets are pairwise disjoint and cover $S$. The two families so
obtained together form an open refinement covering $X$ with multiplicity
at most two. $\blacksquare$
