---
name: Topological groups are completely regular
kind: implication
hypotheses: [admits-topological-group-structure]
conclusion: completely-regular
status: lean
lean: TopologyByExample.completelyRegularSpace_of_admitsGroup
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md)
is [completely regular](../properties/completely-regular.md).

## Proof

Choose a compatible group structure. For each neighbourhood $U$ of the
identity, take the pairs $(x,y)$ with $xy^{-1}\in U$. These sets form
a base for the right uniformity. Inversion and multiplication at the
identity give the symmetry and composition axioms, and right translation
shows that the induced topology is the original topology. Every uniform
space is completely regular. $\blacksquare$
