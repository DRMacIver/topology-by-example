---
name: 'Countably paracompact collectionwise Hausdorff W-spaces that are T₀ spaces with torsion homeomorphism group and finitely many orbits are pseudonormal'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, countably-paracompact, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.WSpace.pseudo_of_cp
lean_proof: >-
  @TopologyByExample.WSpace.pseudo_of_cp X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t h4 h5 h6) h3
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ is [$T_0$](../properties/t0.md) and its homeomorphism group is
[torsion](../properties/torsion-homeomorphism-group.md) with
[finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Each point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
which is a closed point by $T_0$.
Apply the [pseudonormality criterion](w-space-collectionwise-hausdorff-pseudonormal-test.md). $\blacksquare$
