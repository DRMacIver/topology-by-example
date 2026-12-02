---
name: A partition into two nondegenerate connected sets
status: lean
lean: TopologyByExample.SuslinLine.not_biconnectedSpace
axioms:
- binary-souslin-tree
---
## Statement

The space $S$ is not biconnected.

## Proof

Fix $c\in S$. The sets $(-\infty,c)$ and $[c,\infty)$ partition $S$
into two disjoint connected subsets. Density and the absence of endpoints
ensure that each contains more than one point. $\blacksquare$
