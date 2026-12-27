---
name: 'Two-point partial transversals force fullness'
kind: general
status: lean
lean: TopologyByExample.TransversalFans.Data.saturated_full
---
## Statement

In the [maximal construction](transversal-fan-maximal.md)
suppose every finite set is small. Then each pair of distinct
tips has a common node.

## Proof

Let $x$ and $y$ split at $n$. The pair $\{x,y\}$ itself
is a partial transversal at that level. It has small intersection
with every member, so occurs in $\mathcal A_n$. $\blacksquare$
