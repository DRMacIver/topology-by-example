---
name: 'Closed compact neighbourhoods in collectionwise Hausdorff $T_0$ spaces with a countable dispersion set, a torsion homeomorphism group and finitely many orbits'
kind: implication
hypotheses: [collectionwise-hausdorff, has-countable-dispersion-set, weakly-locally-compact, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.local_dispersion
lean_proof: >-
  @TopologyByExample.CollectionwiseHausdorffSpace.local_dispersion X t h1 h2 h3
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t h4 h5 h6)
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If the homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
closed by $T_0$. The [countable exceptions criterion](collectionwise-hausdorff-countable-exceptions-compact-closures.md)
gives compact closure to each compact neighbourhood, hence also to
its interior. $\blacksquare$
