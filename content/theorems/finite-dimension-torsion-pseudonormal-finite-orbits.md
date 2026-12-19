---
name: Pseudonormality and finite orbit height in the torsion criterion
kind: implication
hypotheses: [locally-path-connected, semilocally-simply-connected, finite-dimensional, aspherical, pseudonormal, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.pseudo_orbits
---
## Statement

Let $X$ be [locally path connected](../properties/locally-path-connected.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). Suppose also that $X$ is
[pseudonormal](../properties/pseudonormal.md).
If $X$ is [$T_0$](../properties/t0.md) with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Each orbit is an [antichain in the specialisation order](t0-torsion-finitely-many-orbits-implies-d-space.md).
A strict descent visits each orbit at most once, so from any point
we can descend to a closed point.

A closed singleton is countable. Hence it can be separated
by disjoint open neighbourhoods from a closed discrete set missing it.
The standard simplex is compact and metrizable, hence sequential.
Thus every singular simplex has
[image with compact closure](compact-closures-of-sequential-images.md).
Apply the [compact simplex closure criterion](aspherical-compact-simplex-closures-torsion.md). $\blacksquare$
