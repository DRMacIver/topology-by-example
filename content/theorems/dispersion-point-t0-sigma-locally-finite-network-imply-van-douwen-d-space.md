---
name: 'A dispersion point and a σ-locally finite network in a T₀ space give the D-space property'
kind: implication
hypotheses: [t0, has-dispersion-point, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.vanDouwen_network_dispersion_point
---
## Statement

Every [$T_0$](../properties/t0.md) space with a
[dispersion point](../properties/has-dispersion-point.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).

## Proof

The network restricts to the subspace of closed points. This is
a $T_1$ space, so [it is a D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).
Every point [specialises to a closed point](dispersion-point-t0-closed-specialisations.md).
Thus a closed discrete kernel for the restricted assignment
[also works in the ambient space](menger-closed-specializations.md). $\blacksquare$
