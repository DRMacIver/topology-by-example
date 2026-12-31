---
name: 'Local relative compactness of collectionwise Hausdorff W-spaces from selection at infinity and point specialisations'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.collectionwise-hausdorff, ~arg1.t-half, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.sequential, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.t-half, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.collectionwise-hausdorff, ~arg1.fixed-point-property, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.sequential, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.fixed-point-property, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.torsion-homeomorphism-group, ~arg1.finitely-many-orbits, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.sequential, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.torsion-homeomorphism-group, ~arg1.finitely-many-orbits, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.countable-fan-tightness, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.has-dispersion-point, arg1.locally-relatively-compact]
  - [~arg1.w-space, ~result.sequential, ~result.alpha-4, ~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.has-dispersion-point, arg1.locally-relatively-compact]
status: lean
lean: TopologyByExample.WSpace.relative_four_cwh
lean_proof: >-
  ⟨fun w f c d ↦ @TopologyByExample.WSpace.relative_fan_cwh X t w f c
  (TopologyByExample.THalfSpace.closedPoint d),
  fun w s a c d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w s a c
  (TopologyByExample.THalfSpace.closedPoint d),
  fun w f c d ↦ @TopologyByExample.WSpace.relative_fan_cwh X t w f c
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t d),
  fun w s a c d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w s a c
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t d),
  fun w f c z g d ↦ @TopologyByExample.WSpace.relative_fan_cwh X t w f c
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t z g d),
  fun w s a c z g d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w s a c
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t z g d),
  fun w f c z d ↦ @TopologyByExample.WSpace.relative_fan_cwh X t w f c
  (@TopologyByExample.closed_specialisation_dispersion_point X t z d),
  fun w s a c z d ↦ @TopologyByExample.WSpace.relative_four_cwh X t w s a c
  (@TopologyByExample.closed_specialisation_dispersion_point X t z d)⟩
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md). Suppose the
[one-point compactification](../operators/one-point-compactification.md)
has [countable fan tightness](../properties/countable-fan-tightness.md)
or is [sequential](../properties/sequential.md) with
[$\alpha_4$](../properties/alpha-4.md).
Then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md)
under any of the following hypotheses.

* $X$ is [$T_{1/2}$](../properties/t-half.md).
* $X$ has the [fixed-point property](../properties/fixed-point-property.md).
* $X$ is [$T_0$](../properties/t0.md) and its homeomorphism group is
  [torsion](../properties/torsion-homeomorphism-group.md) with
  [finitely many orbits](../properties/finitely-many-orbits.md).
* $X$ is $T_0$ and has a [dispersion point](../properties/has-dispersion-point.md).

## Proof

Each hypothesis provides a closed specialisation of every point.
Use the [$T_{1/2}$ property](t-half-closed-specialisations.md),
the [fixed-point property](fixed-point-property-closed-specialization.md),
the [minimal specialisation argument](torsion-finite-orbits-minimal-specialisation.md)
in a $T_0$ space or the [dispersion point argument](dispersion-point-t0-closed-specialisations.md),
respectively.

In the fan tightness case, countable compact subsets of $X$ have
[compact closure](collectionwise-hausdorff-countable-exceptions-compact-closures.md),
so use the [fan tightness test](one-point-w-space-fan-test.md).
In the sequential case with $\alpha_4$ apply the
[closed point test](one-point-w-space-collectionwise-selection.md). $\blacksquare$
