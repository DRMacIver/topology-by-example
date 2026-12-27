---
name: 'Arbitrary products of compact-bounded spaces'
kind: general
concerns:
  properties: [compact-bounded]
status: lean
lean: TopologyByExample.CompactBoundedSpace.pi
---
## Statement

Any product of [compact-bounded](../properties/compact-bounded.md)
spaces is compact-bounded.

## Proof

Inside each given nonempty open set in $\prod_{i\in I}X_i$, choose a
nonempty basic box. For each coordinate $i$ choose a compact set $K_i$
meeting the $i$th projection of every chosen box. The compact product
$\prod_i K_i$ then meets every box. $\blacksquare$
