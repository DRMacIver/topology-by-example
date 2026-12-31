---
name: 'Core-compact collectionwise Hausdorff W-spaces that are T₀ spaces with torsion homeomorphism group and finitely many orbits are locally relatively compact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, core-compact, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.WSpace.relative_of_core
lean_proof: >-
  @TopologyByExample.WSpace.relative_of_core X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t h4 h5 h6) h3
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md) and its homeomorphism group is
[torsion](../properties/torsion-homeomorphism-group.md) with
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
which is a closed point by $T_0$.
Apply the [core-compactness criterion](w-space-collectionwise-hausdorff-core-test.md). $\blacksquare$
