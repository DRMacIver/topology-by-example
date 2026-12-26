---
name: Nonempty separable hyperconnected P-spaces are contractible
kind: implication
hypotheses: [hyperconnected, p-space, separable]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.HyperconnectedSpecialization.contractible_of_pSpace
---
## Statement

A nonempty [separable](../properties/separable.md)
[hyperconnected](../properties/hyperconnected.md)
[P-space](../properties/p-space.md) is
[contractible](../properties/contractible.md).

## Proof

Take a [curve converging to every point](common-limit-p-space.md)
and use it to [contract the identity](common-limit-map-contraction.md).
$\blacksquare$
