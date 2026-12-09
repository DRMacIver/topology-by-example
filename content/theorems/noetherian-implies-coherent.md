---
name: Noetherian spaces are coherent
kind: implication
hypotheses: [noetherian]
conclusion: coherent
status: lean
lean: TopologyByExample.coherentSpace_of_noetherianSpace
---
## Statement

Every [Noetherian](../properties/noetherian.md) space is [coherent](../properties/coherent.md).

## Proof

In a Noetherian space every subset is compact; in particular the intersection of any two compact saturated subsets is compact. $\blacksquare$
