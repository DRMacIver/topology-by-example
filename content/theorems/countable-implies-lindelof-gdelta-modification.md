---
name: Countable spaces have Lindelöf $G_\delta$ modifications
kind: implication
hypotheses: [countable]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_countable
---
## Statement

Every [countable](../properties/countable.md) space has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

The modification has the same underlying set and so is countable,
hence [Lindelöf](countable-implies-lindelof.md). $\blacksquare$
