---
name: Pseudonormality, finite orbit height and torsion via based loops
kind: implication
hypotheses: [semilocally-simply-connected, finite-dimensional, aspherical, pseudonormal, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoops.pseudo_orbits
---
## Statement

Let $X$ be [semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md),
[aspherical](../properties/aspherical.md) and
[pseudonormal](../properties/pseudonormal.md).
If $X$ is [$T_0$](../properties/t0.md) with
[finitely many orbits](../properties/finitely-many-orbits.md) and a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md),
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Each orbit is an [antichain](t0-torsion-finitely-many-orbits-implies-d-space.md)
under specialisation. A chain has at most one point per orbit, so
each point specialises to a minimal point, which is closed.

A closed singleton is countable, so pseudonormality separates it
from every closed discrete set missing it by disjoint open sets.
Apply the [based loop criterion](aspherical-based-loops-closed-specialisations.md). $\blacksquare$
