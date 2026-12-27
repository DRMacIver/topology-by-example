---
name: Pulling a Lindelöf $G_\delta$ modification back by a closed map
kind: general
concerns: {properties: [lindelof-gdelta-modification, compact]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_closedMap
---
## Statement

Let $f:X\to Y$ be closed with [compact](../properties/compact.md)
fibres. If $Y$ and each fibre have a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md), then so does $X$.

## Proof

The modified map is [closed](gdelta-modification-closed-map.md)
and [its fibres are Lindelöf](gdelta-modification-subspace.md).
Hence the [preimage of $Y_\delta$ is Lindelöf](lindelof-closed-preimage.md). $\blacksquare$
