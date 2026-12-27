---
name: Lindelöf P-spaces are Alster
kind: implication
hypotheses: [lindelof, p-space]
conclusion: alster
status: lean
lean: TopologyByExample.Alster.of_pSpace
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [P-space](../properties/p-space.md) is [Alster](../properties/alster.md).

## Proof

Every $G_\delta$ set is open in a P-space. Since singletons are compact,
the given family covers the space, and Lindelöfness gives the result. $\blacksquare$
