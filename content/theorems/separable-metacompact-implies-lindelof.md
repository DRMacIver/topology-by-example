---
name: Separable and Metacompact implies lindelof
kind: implication
hypotheses: [separable, metacompact]
conclusion: lindelof
status: lean
lean: TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace
---
## Statement

Every space that is [separable](../properties/separable.md) and [metacompact](../properties/metacompact.md) is [Lindelöf](../properties/lindelof.md).

## Proof

Choose a point-finite open refinement and a countable dense subset. Every nonempty member meets this subset, and each point belongs to only finitely many members. There are therefore only countably many nonempty members. Choosing a containing member of the original cover for each gives a countable subcover. $\blacksquare$
