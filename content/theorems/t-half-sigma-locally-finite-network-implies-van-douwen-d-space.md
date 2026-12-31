---
name: '$T_{1/2}$ spaces with a σ-locally finite network are D-spaces'
kind: implication
hypotheses: [t-half, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.OnePointTests.dSpace_network_tHalf
---
## Statement

Every [$T_{1/2}$](../properties/t-half.md) space with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

The subspace of closed points is $T_1$ and inherits the network by
intersection, so it is a
[D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).
Every point [specialises to a closed point](t-half-closed-specialisations.md).
Consequently for any neighbourhood assignment a closed discrete kernel
in the subspace [works in the whole space](menger-closed-specializations.md).
$\blacksquare$
