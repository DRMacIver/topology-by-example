---
name: Discrete kernels in Menger $T_D$ $d$-spaces with finitely many orbits
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits, menger]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.LocallyClosedOrbits.vanDouwen_of_menger
---
## Statement

Every [Menger](../properties/menger.md) [$T_D$](../properties/t-d.md)
[$d$-space](../properties/d-space.md) with
[finitely many orbits](../properties/finitely-many-orbits.md)
is a [D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Each point has a [closed specialisation](locally-closed-orbit-closed-point.md).
The [Menger criterion for closed discrete kernels](menger-closed-specializations.md)
therefore applies. $\blacksquare$
