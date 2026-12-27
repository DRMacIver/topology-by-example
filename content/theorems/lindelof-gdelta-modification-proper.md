---
name: Proper maps with countable fibres and Lindelöf $G_\delta$ modifications
kind: general
concerns: {properties: [lindelof-gdelta-modification, countable]}
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_proper
---
## Statement

Let $f:X\to Y$ be proper with [countable](../properties/countable.md)
fibres. If $Y$ has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md), then so does $X$.

## Proof

A proper map is closed with compact fibres. Countable spaces
[have Lindelöf modifications](countable-implies-lindelof-gdelta-modification.md),
so the [closed map theorem](lindelof-gdelta-modification-closed-map.md) applies. $\blacksquare$
