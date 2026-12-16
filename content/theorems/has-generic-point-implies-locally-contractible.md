---
name: A generic point gives local contractibility
kind: implication
hypotheses: [has-generic-point]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.HasGenericPoint.localContractible
---
## Statement

Every space with a [generic point](../properties/has-generic-point.md)
is [locally contractible](../properties/locally-contractible.md).

## Proof

Every nonempty open set contains the generic point and this point
remains generic in the subspace. Thus each such set is
[contractible](has-generic-point-implies-contractible.md). $\blacksquare$
