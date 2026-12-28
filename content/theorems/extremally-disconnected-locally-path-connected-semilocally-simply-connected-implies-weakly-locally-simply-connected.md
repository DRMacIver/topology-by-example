---
name: Simply connected neighbourhoods in extremally disconnected spaces
kind: implication
hypotheses: [extremally-disconnected, locally-path-connected, semilocally-simply-connected]
conclusion: weakly-locally-simply-connected
status: lean
lean: TopologyByExample.ExtremallyDisconnectedCovers.weakLocalSimple
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md),
[locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
space is
[weakly locally simply connected](../properties/weakly-locally-simply-connected.md).

## Proof

Each point lies in its path component. This is an open neighbourhood
by local path connectedness and is
[simply connected](extremally-disconnected-simply-connected-components.md).
$\blacksquare$
