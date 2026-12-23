---
name: Countably compact spaces with three layers
kind: general
concerns:
  properties: [countably-compact]
status: lean
lean: TopologyByExample.ThreeLayers.countablyCompactSpace
---
## Statement

Let $L$, $A$ and $B$ be subsets of a space $Z$, and let $X=\Lambda_Z(L;A,B)$ be the [space with three layers](../glossary/three-layers.md). If $L$, $A$ and $B$ are [countably compact](../properties/countably-compact.md) subspaces of $Z$, then $X$ is countably compact.

## Proof

The three layers are homeomorphic to $L$, $A$ and $B$. A union of finitely many countably compact subspaces is countably compact. $\blacksquare$
