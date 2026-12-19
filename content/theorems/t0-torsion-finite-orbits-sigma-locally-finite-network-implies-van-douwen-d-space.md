---
name: D-spaces from a σ-locally finite network and finite orbits and torsion
kind: implication
hypotheses: [t0, torsion-homeomorphism-group, finitely-many-orbits, sigma-locally-finite-network]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.OrbitCovers.vanDouwen_of_network
---
## Statement

Every [T₀](../properties/t0.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
that has a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Each orbit is [an antichain in the specialisation order](t0-torsion-finitely-many-orbits-implies-d-space.md).
Starting at any point, a strict descent therefore stops after finitely
many steps at a closed point. Thus every point has a closed specialisation.
The subspace of closed points is T₁ and inherits a σ-locally finite
network by intersection. Thus it is a
[D-space](t1-sigma-locally-finite-network-implies-van-douwen-d-space.md).
For a neighbourhood assignment on $X$, a closed discrete kernel for
its restriction to that subspace
[remains closed discrete and still gives a cover](menger-closed-specializations.md)
in $X$. $\blacksquare$
