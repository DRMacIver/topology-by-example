---
name: 'Discrete kernels from a σ-locally finite network and compact point closures'
kind: implication
hypotheses: [compact-point-closures, t0, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.CompactPointClosures.vanDouwen_of_network
---
## Statement

If a [$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md) has a
[σ-locally finite network](../properties/sigma-locally-finite-network.md),
it is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

The subspace of closed points is $T_1$ and inherits the network
by restriction. Thus it is a
[D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).
Every point has a
[closed specialisation](compact-point-closures-closed-specialisations.md).
Consequently [kernels on the closed points suffice](menger-closed-specializations.md). $\blacksquare$
