---
name: Separable hyperconnected P-spaces are locally contractible
kind: implication
hypotheses: [hyperconnected, p-space, separable]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.HyperconnectedSpecialization.localContractible_of_pSpace
---
## Statement

Every [separable](../properties/separable.md)
[hyperconnected](../properties/hyperconnected.md)
[P-space](../properties/p-space.md) is
[locally contractible](../properties/locally-contractible.md).

## Proof

Given a nonempty open set, choose a
[curve converging to every point of the space](common-limit-p-space.md).
A [tail of the curve contracts the open set](common-limit-neighbourhood-contraction.md).
Thus all nonempty open sets are contractible and they form a
basis. $\blacksquare$
