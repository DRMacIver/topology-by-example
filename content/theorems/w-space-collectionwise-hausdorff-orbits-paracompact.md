---
name: 'Almost Lindelöf collectionwise Hausdorff W-spaces that are T₀ spaces with torsion homeomorphism group and finitely many orbits are paracompact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, almost-lindelof, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: paracompact
status: lean
lean: TopologyByExample.WSpace.para_of_almost
lean_proof: >-
  @TopologyByExample.WSpace.para_of_almost X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t h4 h5 h6) h3
---
## Statement

Let $X$ be an [almost Lindelöf](../properties/almost-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md) and its homeomorphism group is
[torsion](../properties/torsion-homeomorphism-group.md) with
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

Each point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
which is a closed point by $T_0$.
Apply the [paracompactness criterion](w-space-collectionwise-hausdorff-paracompact-test.md). $\blacksquare$
