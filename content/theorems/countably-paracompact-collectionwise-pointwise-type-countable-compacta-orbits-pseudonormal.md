---
name: 'Pseudonormality from countable compacta and finite orbit height'
kind: implication
hypotheses: [collectionwise-hausdorff, countably-paracompact, compact-sets-countable, pointwise-countable-type, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_countable
lean_proof: >-
  @TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_countable X t h1 h2 h3 h4
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t h5 h6 h7)
---
## Statement

Let $X$ be a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
with [only countable compact subsets](../properties/compact-sets-countable.md).
If its homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [pseudonormal](../properties/pseudonormal.md).

## Proof

Every point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
closed by $T_0$. Countability gives [compact closure to each compact set](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
The [pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md)
now applies. $\blacksquare$
