---
name: Finite fundamental groups from extremal disconnectedness and local hypotheses
kind: implication
hypotheses: [extremally-disconnected, locally-path-connected, semilocally-simply-connected]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.ExtremallyDisconnectedCovers.finiteFundamentalGroup
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md),
[locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
space has [finite fundamental groups](../properties/finite-fundamental-group.md).

## Proof

Every loop lies in the path component of its basepoint. That component
is [simply connected](extremally-disconnected-simply-connected-components.md),
so the loop contracts there. Every fundamental group is therefore
trivial and in particular finite. $\blacksquare$
