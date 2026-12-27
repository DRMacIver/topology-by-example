---
name: Alster and $\Delta$ conditions give Lindelöf modifications
kind: implication
hypotheses: [t2, alster, delta-set-space]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_deltaSet
---
## Statement

Every [Hausdorff](../properties/t2.md) [Alster](../properties/alster.md)
[$\Delta$-space](../properties/delta-set-space.md) has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

The [compact subsets are scattered](t2-delta-set-space-compact-subsets.md).
This [suffices in an Alster space](alster-scattered-compact-subsets-lindelof-gdelta-modification.md). $\blacksquare$
