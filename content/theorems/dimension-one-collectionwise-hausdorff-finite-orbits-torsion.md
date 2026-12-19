---
name: Finite orbit height and torsion in collectionwise Hausdorff spaces of dimension at most one
kind: implication
hypotheses: [semilocally-simply-connected, dim-at-most-one, collectionwise-hausdorff, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.CWComplexes.CyclicChains.BasedLoopsOne.cwh_orbits
---
## Statement

Let $X$ be [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
[$T_0$](../properties/t0.md),
[semilocally simply connected](../properties/semilocally-simply-connected.md)
and of [dimension at most one](../properties/dim-at-most-one.md).
If its homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
and has [finitely many orbits](../properties/finitely-many-orbits.md),
then $X$ has [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md).

## Proof

Each [specialisation chain meets each orbit at most once](t0-torsion-finitely-many-orbits-implies-d-space.md).
Starting at any point, taking strict specialisations must therefore
end at a closed point. Collectionwise Hausdorffness
[separates closed points from closed discrete sets](dimension-one-collectionwise-hausdorff-fixed-point-torsion.md)
missing them. Apply the [closed specialisation criterion](dimension-one-separated-specialisations.md).
$\blacksquare$
