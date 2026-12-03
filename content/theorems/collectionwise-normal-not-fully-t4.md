---
name: Collectionwise normality does not imply full T₄
kind: general
status: lean
lean: TopologyByExample.RudinDowker.collectionwiseNormal_not_fullyT4
---
## Statement

A family $(F_i)_{i \in I}$ of subsets of a space is *discrete* if every point has an open neighbourhood meeting at most one $F_i$, and a space is *collectionwise normal* if every discrete family of closed sets has pairwise disjoint open expansions $F_i \subseteq U_i$. There is a collectionwise normal space that is not [fully T₄](../properties/fully-t4.md).

## Proof

In [Rudin's space](../spaces/rudin-dowker-space/index.md), every discrete family of closed sets has [pairwise disjoint open expansions](../spaces/rudin-dowker-space/results/collectionwise-normality.md), so the space is collectionwise normal. On the other hand, the space is not [countably paracompact](../properties/countably-paracompact.md), since it has a decreasing sequence of closed sets with empty intersection that admits [no decreasing sequence of open expansions with empty intersection](../spaces/rudin-dowker-space/results/closed-tail-obstruction.md). Because [every fully T₄ space is countably paracompact](fully-t4-implies-countably-paracompact.md), Rudin's space is not fully T₄. $\blacksquare$
