---
name: D-spaces from the Menger property and finitely many orbits
kind: implication
hypotheses: [t0, torsion-homeomorphism-group, finitely-many-orbits, menger]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.OrbitCovers.vanDouwen_of_menger
---
## Statement

Every [T₀](../properties/t0.md) [Menger](../properties/menger.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Each orbit is [an antichain in the specialisation order](t0-torsion-finitely-many-orbits-implies-d-space.md).
Starting at any point, a strict descent therefore stops after finitely
many steps at a closed point. Thus every point has a closed specialisation.
The [closed specialisation criterion](menger-closed-specializations.md)
for Menger spaces applies. Indeed, an open family covering the closed
points covers the whole space. One can therefore find a closed discrete
kernel for the restricted neighbourhood assignment on the closed points
and use the same kernel in $X$. $\blacksquare$
