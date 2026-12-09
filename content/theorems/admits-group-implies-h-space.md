---
name: Topological groups are H-spaces
kind: implication
hypotheses:
- admits-topological-group-structure
conclusion: h-space
status: lean
lean: TopologyByExample.CWComplexes.admitsTopologicalGroupStructure_admitsHSpaceStructure
---
## Statement

Every space that [admits a topological group structure](../properties/admits-topological-group-structure.md) is an [H-space](../properties/h-space.md).

## Proof

The continuous group multiplication and identity element satisfy the H-space axioms strictly, with constant homotopies to the identity map. $\blacksquare$
