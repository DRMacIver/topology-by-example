---
name: Full T₄ implies collectionwise normality
kind: general
status: lean
lean: TopologyByExample.FullyT4Space.disjoint_open_expansion
references:
  - {source: bing-1951-metrization, locator: "Theorem 12, pp. 183–184"}
---
## Statement

Every fully T₄ space is collectionwise normal.

A family $(F_i)_{i\in I}$ is *discrete* if every point has an open
neighbourhood meeting at most one $F_i$. A space is *collectionwise normal*
if every discrete family of closed sets has pairwise disjoint open expansions
$F_i\subseteq U_i$. The index set is arbitrary.

## Proof

For each $x$, choose an open neighbourhood $O_x$ meeting at most one $F_i$.
By the [point-star form of full T₄](../properties/fully-t4.md), there is an open
cover $\mathcal V$ such that the union of its members containing any fixed
point lies in some $O_x$. Set
$$U_i=\bigcup\{V\in\mathcal V:V\cap F_i\ne\varnothing\}.$$
These sets are open and contain the respective $F_i$. If a point belonged
to $U_i\cap U_j$, two members of $\mathcal V$ containing that point would
meet $F_i$ and $F_j$. Their union lies in one $O_x$, so $i=j$.
The argument applies even when the discrete family's members are not closed.
$\blacksquare$

The converse fails: [Rudin's space](../spaces/rudin-dowker-space/index.md)
is [collectionwise normal](../spaces/rudin-dowker-space/results/collectionwise-normality.md)
but [not fully T₄](collectionwise-normal-not-fully-t4.md).
