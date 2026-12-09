---
name: Rationally acyclic subsingleton spaces are contractible
kind: implication
hypotheses:
- subsingleton
- rationally-acyclic
conclusion: contractible
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_rationallyAcyclic_contractible
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md) space with [at most one point](../properties/subsingleton.md) is [contractible](../properties/contractible.md).

## Proof

A rationally acyclic space is nonempty; a nonempty space with at most one point is contractible. $\blacksquare$
