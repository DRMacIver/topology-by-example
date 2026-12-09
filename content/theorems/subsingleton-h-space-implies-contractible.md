---
name: Subsingleton H-spaces are contractible
kind: implication
hypotheses:
- subsingleton
- h-space
conclusion: contractible
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_admitsHSpaceStructure_contractible
---
## Statement

Every [H-space](../properties/h-space.md) with [at most one point](../properties/subsingleton.md) is [contractible](../properties/contractible.md).

## Proof

An H-space carries a distinguished homotopy unit and is therefore nonempty; a nonempty space with at most one point is contractible. $\blacksquare$
