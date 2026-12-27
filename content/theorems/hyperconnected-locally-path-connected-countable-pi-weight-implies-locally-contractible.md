---
name: Local contractibility in hyperconnected locally path connected spaces of countable π-weight
kind: implication
hypotheses: [countable-pi-weight, hyperconnected, locally-path-connected]
conclusion: locally-contractible
status: lean
lean: TopologyByExample.CommonLimit.localContractible_of_countablePiWeight
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md)
[locally path connected](../properties/locally-path-connected.md)
space of [countable $\pi$-weight](../properties/countable-pi-weight.md)
is [locally contractible](../properties/locally-contractible.md).

## Proof

If there is any nonempty open set, the space admits a
[curve converging to every point](common-limit-countable-pi-weight.md).
[Every nonempty open set contracts](common-limit-neighbourhood-contraction.md)
using a tail of this curve. Such sets form a basis, including
the empty basis when the space is empty. $\blacksquare$
