---
name: Networks and discrete kernels in $T_D$ $d$-spaces with finitely many orbits
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.LocallyClosedOrbits.vanDouwen_of_network
---
## Statement

Every [$T_D$](../properties/t-d.md) [$d$-space](../properties/d-space.md)
with [finitely many orbits](../properties/finitely-many-orbits.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

The subspace of closed points is $T_1$. Intersecting the network with
this subspace gives a σ-locally finite network there, so the subspace is a
[D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).
Every point of the whole space has a
[closed specialisation](locally-closed-orbit-closed-point.md), so
[closed discrete kernels on the subspace suffice](menger-closed-specializations.md).
$\blacksquare$
