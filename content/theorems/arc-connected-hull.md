---
name: "Small arc-connected subspaces containing prescribed points"
kind: general
concerns:
  properties: [arc-connected, cardinality-at-most-c]
status: lean
lean: TopologyByExample.ArcConnectedSpace.exists_hull
---
## Statement

Suppose $X$ is [arc-connected](../properties/arc-connected.md) and
$\mathfrak c\le\kappa$. Every $A\subseteq X$ of cardinality at most
$\kappa$ is contained in an arc-connected subspace of cardinality at most
$\kappa$.

## Proof

Choose an arc for each ordered pair of distinct points of $X$ and a
constant path for each equal pair. Put $A_0=A$. Let $A_{n+1}$ be the
union of the chosen path images for pairs in $A_n$. The sets increase,
and by induction $|A_n|\le\kappa$, since
$\kappa\cdot\kappa\cdot\mathfrak c=\kappa$.

Their countable union still has cardinality at most $\kappa$.
Two of its points occur together at some finite stage, and the next
stage contains the chosen path between them. Restricting the codomain
of an embedding to a subspace containing its image preserves the
embedding. $\blacksquare$
