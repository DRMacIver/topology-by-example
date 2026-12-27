---
name: Real images of spaces with Lindelöf $G_\delta$ modifications
kind: implication
hypotheses: [lindelof-gdelta-modification]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.LindelofGDeltaModification.functionallyCountable
---
## Statement

Every space with a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) is
[functionally countable](../properties/functionally-countable.md).

## Proof

The range of a continuous real function has
[a Lindelöf modification](lindelof-gdelta-modification-images.md)
and $G_\delta$ points, so is
[countable](lindelof-gdelta-modification-gdelta-points-implies-countable.md). $\blacksquare$
