---
name: Scattered Alster spaces have Lindelöf $G_\delta$ modifications
kind: implication
hypotheses: [scattered, alster]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) [Alster](../properties/alster.md) space has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Every subspace is scattered. In particular
[the compact subsets are scattered](alster-scattered-compact-subsets-lindelof-gdelta-modification.md). $\blacksquare$
