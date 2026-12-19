---
name: Pointed contractions give a homotopy unit
kind: implication
hypotheses: [pointed-contractions]
conditions: [nonempty]
conclusion: h-space
status: lean
lean: TopologyByExample.PointedContractions.admitsHSpace
---
## Statement

A nonempty space admitting
[pointed contractions at every point](../properties/pointed-contractions.md)
[admits an H-space structure](../properties/h-space.md).

## Proof

Choose a point $e$ and let the product of any two points be $e$.
Both translations by $e$ are constant at $e$. Reversing a contraction
fixing $e$ gives a homotopy from each translation to the identity
relative to $\{e\}$. $\blacksquare$
