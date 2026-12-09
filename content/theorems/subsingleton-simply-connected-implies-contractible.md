---
name: Simply connected subsingleton spaces are contractible
kind: implication
hypotheses:
- subsingleton
- simply-connected
conclusion: contractible
status: lean
lean: TopologyByExample.CWComplexes.subsingleton_simplyConnected_contractible
---
## Statement

Every [simply connected](../properties/simply-connected.md) space with [at most one point](../properties/subsingleton.md) is [contractible](../properties/contractible.md).

## Proof

A simply connected space is nonempty; a nonempty space with at most one point is a one-point space and hence contractible. $\blacksquare$
