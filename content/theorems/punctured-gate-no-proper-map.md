---
name: Proper images of the punctured gate space are strongly infinite-dimensional
kind: general
concerns:
  properties: [weakly-infinite-dimensional, weakly-contractible, contractible]
  spaces: [punctured-gate-space]
status: lean
lean: TopologyByExample.Gate.puncture_no_proper_weakDimension
---
## Statement

The [punctured gate space](../spaces/punctured-gate-space/index.md)
admits no continuous closed map with compact fibres to any weakly
infinite-dimensional space.

## Proof

Such a map would give a [contraction of the puncture](weak-dimension-contractible-puncture.md)
since the whole space is [contractible](../spaces/gate-space/contractible.md)
and the [apex is homotopically unstable](gate-space-instability.md).
But [no contraction exists](../spaces/punctured-gate-space/contractible.md).
$\blacksquare$
