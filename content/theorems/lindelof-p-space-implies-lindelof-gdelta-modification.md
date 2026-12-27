---
name: Lindelöf P-spaces have Lindelöf $G_\delta$ modifications
kind: implication
hypotheses: [lindelof, p-space]
conclusion: lindelof-gdelta-modification
status: lean
lean: TopologyByExample.LindelofGDeltaModification.of_pSpace
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md) has a [Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md).

## Proof

A P-space is [homeomorphic to its modification](gdelta-modification-homeomorph.md). $\blacksquare$
