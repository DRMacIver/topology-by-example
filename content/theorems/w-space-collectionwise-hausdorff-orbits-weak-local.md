---
name: 'Weakly locally compact collectionwise Hausdorff W-spaces that are T₀ spaces with torsion homeomorphism group and finitely many orbits are locally relatively compact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, weakly-locally-compact, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.WSpace.relative_of_weak
lean_proof: >-
  @TopologyByExample.WSpace.relative_of_weak X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t h4 h5 h6) h3
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md) and its homeomorphism group is
[torsion](../properties/torsion-homeomorphism-group.md) with
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
which is a closed point by $T_0$.
Apply the [compact neighbourhood criterion](w-space-collectionwise-hausdorff-weak-local-test.md). $\blacksquare$
