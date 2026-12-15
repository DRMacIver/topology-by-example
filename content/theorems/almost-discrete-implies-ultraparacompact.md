---
name: 'Almost discrete spaces are ultraparacompact'
kind: implication
hypotheses: [almost-discrete]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.ultraparacompact
---
## Statement

Every [almost discrete](../properties/almost-discrete.md) space is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

Given an open cover, choose a member $U$ containing the unique
nonisolated point. The set $U$ and the singletons outside it form a
pairwise disjoint open refinement. $\blacksquare$
