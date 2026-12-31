---
name: 'Paracompactness from pointwise countable type and finite orbit height'
kind: implication
hypotheses: [collectionwise-hausdorff, lindelof, t0, torsion-homeomorphism-group, finitely-many-orbits, pointwise-countable-type]
conclusion: paracompact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paracompact_type_orbits
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Lindelöf](../properties/lindelof.md) [$T_0$](../properties/t0.md) space
of [pointwise countable type](../properties/pointwise-countable-type.md).
If the homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ is [paracompact](../properties/paracompact.md).

## Proof

Each point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
which is closed by $T_0$. Thus the
[paracompactness criterion](collectionwise-hausdorff-lindelof-pointwise-type-paracompact.md)
applies. $\blacksquare$
