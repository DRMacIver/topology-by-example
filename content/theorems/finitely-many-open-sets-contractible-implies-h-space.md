---
name: Contractible spaces with finitely many open sets admit H-space structures
kind: implication
hypotheses: [finitely-many-open-sets, contractible]
conclusion: h-space
status: lean
lean: TopologyByExample.FiniteOpens.admitsHSpace
---
## Statement

Every [contractible space](../properties/contractible.md) with
[finitely many open sets](../properties/finitely-many-open-sets.md)
admits an [H-space structure](../properties/h-space.md).

## Proof

Choose a point $e$ admitting a
[contraction fixing $e$](finitely-many-open-sets-contractible-pointed-contraction.md).
Define the product of any two points to be $e$. Both translations by
$e$ are constant at $e$, so reversing the contraction gives the two
required homotopies fixing $e$. $\blacksquare$
