---
name: Countable spread makes a σ-locally finite network countable
kind: implication
hypotheses: [countable-spread, sigma-locally-finite-network]
conclusion: countable-network
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_countableSpread
---
## Statement

Every space of [countable spread](../properties/countable-spread.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [countable network](../properties/countable-network.md).

## Proof

In a space of countable spread,
[every locally finite family of nonempty sets is countable](countable-spread-sigma-locally-finite-network-implies-hereditarily-separable.md).
Discarding the empty set from the network leaves a countable union of
such families, hence a countable network. $\blacksquare$
