---
name: Countability from a Lindelöf modification and $G_\delta$ points
kind: implication
hypotheses: [lindelof-gdelta-modification, gdelta-points]
conclusion: countable
status: lean
lean: TopologyByExample.LindelofGDeltaModification.countable
---
## Statement

A space with a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) and [$G_\delta$ points](../properties/gdelta-points.md) is [countable](../properties/countable.md).

## Proof

Its modification is [discrete](gdelta-modification-discrete.md), so
the open cover by singletons has a countable subcover. $\blacksquare$
