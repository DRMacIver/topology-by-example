---
name: Alster spaces with only countable compact subsets
kind: implication
hypotheses: [alster, compact-sets-countable]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_alster_countable
---
## Statement

An [Alster](../properties/alster.md) space with [only countable compact subsets](../properties/compact-sets-countable.md) has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

Each compact subset has a [Lindelöf modification by countability](countable-implies-lindelof-gdelta-modification.md).
This [suffices in an Alster space](alster-compact-implies-lindelof-gdelta-modification.md). $\blacksquare$
