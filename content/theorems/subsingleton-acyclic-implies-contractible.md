---
name: Acyclic subsingleton spaces are contractible
kind: implication
hypotheses:
- subsingleton
- acyclic
conclusion: contractible
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_acyclic_contractible
---
## Statement

Every [acyclic](../properties/acyclic.md) space with [at most one point](../properties/subsingleton.md) is [contractible](../properties/contractible.md).

## Proof

An acyclic space is nonempty; a nonempty space with at most one point is contractible. $\blacksquare$
