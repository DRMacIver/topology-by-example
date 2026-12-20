---
name: Collectionwise Hausdorffness, finite orbit height and simply connected neighbourhoods in the torsion criterion
kind: implication
hypotheses: [weakly-locally-simply-connected, finite-dimensional, aspherical, collectionwise-hausdorff, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
lean_proof: >-
  TopologyByExample.CWComplexes.CyclicChains.torsionFree_of_paths
  (TopologyByExample.CWComplexes.SemilocallySimple.of_weak h1) .cwh_orbits
---
## Statement

Let $X$ be [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
[finite-dimensional](../properties/finite-dimensional.md) and
[aspherical](../properties/aspherical.md). Suppose also that $X$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
If $X$ is [$T_0$](../properties/t0.md) with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
then $X$ has
[torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Each orbit is an [antichain in the specialisation order](t0-torsion-finitely-many-orbits-implies-d-space.md).
A strict descent visits each orbit at most once, so from any point
we can descend to a closed point.

Adjoin a closed point to a closed discrete set missing it. The
result is still closed discrete. Expand its points to pairwise
disjoint open sets and unite all those belonging to the original
set to separate it from the added point.
The standard simplex is compact and metrizable, hence sequential.
Thus every singular simplex has
[image with compact closure](compact-closures-of-sequential-images.md).
Apply the [path refinement criterion](aspherical-refined-path-torsion.md)
using the simply connected neighbourhoods. $\blacksquare$
