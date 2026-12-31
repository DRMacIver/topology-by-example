---
name: 'Compact neighbourhood closures in weakly locally compact sequential collectionwise Hausdorff $T_0$ spaces with a torsion homeomorphism group and finitely many orbits'
kind: implication
hypotheses: [sequential, collectionwise-hausdorff, t0, torsion-homeomorphism-group, finitely-many-orbits, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.relative_orbits
lean_proof: >-
  @TopologyByExample.ClosedPointRetraction.relative_orbits X t h1 h2 h3 h4 h5 (.inl h6)
---
## Statement

Let $X$ be a [$T_0$](../properties/t0.md) space with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many orbits](../properties/finitely-many-orbits.md).
If $X$ is [sequential](../properties/sequential.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and [weakly locally compact](../properties/weakly-locally-compact.md), then it is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md),
which is closed by $T_0$.
Apply the [sequential closed-point criterion](sequential-closed-points-compact-neighbourhoods.md).
$\blacksquare$
