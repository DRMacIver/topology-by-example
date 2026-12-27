---
name: Torsion-free fundamental groups from extremal disconnectedness and local hypotheses
kind: implication
hypotheses: [extremally-disconnected, locally-path-connected, semilocally-simply-connected]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.ExtremallyDisconnectedCovers.torsionFreeFundamentalGroup
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md),
[locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
space has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

Each loop contracts within the
[simply connected path component](extremally-disconnected-simply-connected-components.md)
of its basepoint. The resulting trivial group has no nonidentity element
of finite order. $\blacksquare$
