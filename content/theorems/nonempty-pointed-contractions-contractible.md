---
name: Pointed contractions imply contractibility in a nonempty space
kind: implication
hypotheses: [pointed-contractions]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.PointedContractions.contractible
---
## Statement

A nonempty space admitting
[pointed contractions at every point](../properties/pointed-contractions.md)
is [contractible](../properties/contractible.md).

## Proof

Choose a point $x$. The given homotopy fixing $x$ contracts the space
to $x$. Forgetting the condition at $x$ gives a contraction. $\blacksquare$
