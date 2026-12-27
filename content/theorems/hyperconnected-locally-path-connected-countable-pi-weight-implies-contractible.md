---
name: Contractibility in hyperconnected locally path connected spaces of countable π-weight
kind: implication
hypotheses: [countable-pi-weight, hyperconnected, locally-path-connected]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.CommonLimit.contractible_of_countablePiWeight
---
## Statement

A nonempty [hyperconnected](../properties/hyperconnected.md)
[locally path connected](../properties/locally-path-connected.md)
space of [countable $\pi$-weight](../properties/countable-pi-weight.md)
is [contractible](../properties/contractible.md).

## Proof

Choose a [curve converging to every point](common-limit-countable-pi-weight.md).
Running the curve backwards from infinity
[contracts the identity map](common-limit-map-contraction.md).
$\blacksquare$
