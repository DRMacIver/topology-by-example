---
name: Countable networks from countable extent under $T_{1/2}$
kind: implication
hypotheses: [t-half, countable-extent, sigma-locally-finite-network]
conclusion: countable-network
status: lean
lean: TopologyByExample.THalfSpace.countableNetwork
---
## Statement

A [$T_{1/2}$ space](../properties/t-half.md) of
[countable extent](../properties/countable-extent.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
has a [countable network](../properties/countable-network.md).

## Proof

Every singleton closure
[contains a closed point](t-half-closed-specialisations.md).
The [closed point criterion for networks](countable-extent-network-closed-points.md)
therefore applies with empty exceptional set. $\blacksquare$
