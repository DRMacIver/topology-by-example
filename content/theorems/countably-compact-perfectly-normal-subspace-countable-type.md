---
name: 'Countable type in subspaces of countably compact perfectly normal Hausdorff spaces'
kind: general
concerns:
  properties: [countably-compact, perfectly-normal, t2, countable-type]
status: lean
lean: TopologyByExample.LuzinResolution.subspace_countable_type
---
## Statement

Every subspace of a [countably compact](../properties/countably-compact.md),
[perfectly normal](../properties/perfectly-normal.md)
[Hausdorff space](../properties/t2.md) is of
[countable type](../properties/countable-type.md).

## Proof

Let $K$ be compact in a subspace of $Y$ as above. It is compact,
hence closed, in $Y$. Write $K=\bigcap_n U_n$ with $U_n$ open.
By regularity and compactness choose open $V_n$ with
$K\subseteq V_n\subseteq\overline{V_n}\subseteq U_n$.

The finite intersections $W_n=\bigcap_{i\le n} V_i$ form an outer
base at $K$. Indeed, if an open set $O$ containing $K$ missed
some point $x_n$ of $W_n$ for each $n$, countable compactness would
give a cluster point of $(x_n)$ outside $O$. That point must be in
$\overline{V_i}$ for every $i$, hence in $K$, a contradiction.

Intersect the outer base with the given subspace.
$\blacksquare$

The proof does not enlarge $K$. Every compact subset of the subspace
itself has countable character there.
