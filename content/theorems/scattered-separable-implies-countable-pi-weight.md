---
name: Separable scattered spaces have countable $\pi$-weight
kind: implication
hypotheses: [scattered, separable]
conclusion: countable-pi-weight
status: lean
lean: TopologyByExample.CountablePiWeight.of_scattered
---
## Statement

Separable scattered spaces have countable $\pi$-weight.

## Proof

Each nonempty open set has an isolated point in its subspace topology,
which is then isolated in the space. Every dense set contains all isolated
points, so there are only countably many. Their singletons form a $\pi$-base. $\blacksquare$
