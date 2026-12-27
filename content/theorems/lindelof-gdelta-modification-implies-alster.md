---
name: Lindelöf $G_\delta$ modifications imply the Alster property
kind: implication
hypotheses: [lindelof-gdelta-modification]
conclusion: alster
status: lean
lean: TopologyByExample.LindelofGDeltaModification.alster
---
## Statement

Every space with a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md) is [Alster](../properties/alster.md).

## Proof

Each family in the Alster condition covers the singletons.
The [subcover criterion](lindelof-gdelta-modification-covers.md) applies. $\blacksquare$
