---
name: Torsion-free fundamental groups for collectionwise Hausdorff T₀ spaces with a torsion homeomorphism group and finitely many orbits with a countable dispersion set
kind: implication
hypotheses: [t0, finitely-many-orbits, torsion-homeomorphism-group, collectionwise-hausdorff, has-countable-dispersion-set]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CompactCurveTests.CollectionwiseDispersion.torsionFree_orbits
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md).
Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and admits a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

A specialisation chain [meets each orbit at most once](t0-torsion-finitely-many-orbits-implies-d-space.md).
Hence successive strict specialisations must end at a closed point.
Apply the [compact support criterion for torsion in fundamental groups](compact-curves-torsion-free.md). $\blacksquare$
