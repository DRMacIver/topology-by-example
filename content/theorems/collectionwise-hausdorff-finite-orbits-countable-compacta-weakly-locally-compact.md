---
name: 'Closed compact neighbourhoods in collectionwise Hausdorff $T_0$ spaces with countable compact subsets, a torsion homeomorphism group and finitely many orbits'
kind: implication
hypotheses: [collectionwise-hausdorff, weakly-locally-compact, compact-sets-countable, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.local_countable
lean_proof: >-
  @TopologyByExample.CollectionwiseHausdorffSpace.local_countable X t h1 h2 h3
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t h4 h5 h6)
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space with
[only countable compact subsets](../properties/compact-sets-countable.md).
If its homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
which is closed by $T_0$. The [countable exceptions criterion](collectionwise-hausdorff-countable-exceptions-compact-closures.md)
applies to each compact neighbourhood by its countability. Its
interior therefore has compact closure. $\blacksquare$
