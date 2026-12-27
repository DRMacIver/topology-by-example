---
name: '$T_1$ $\Delta$-spaces are totally path disconnected'
kind: implication
hypotheses: [t1, delta-set-space]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.DeltaSetSpace.totallyPathDisconnected
---
## Statement

Every [$T_1$](../properties/t1.md) [$\Delta$-space](../properties/delta-set-space.md)
is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The unit interval is second countable and
[completely Baire](completely-metrizable-implies-completely-baire.md).
Hence every path has [countable image](delta-set-space-countable-images.md).
In that countable $T_1$ subspace [its endpoints coincide](countable-t1-paths-constant.md).
$\blacksquare$
