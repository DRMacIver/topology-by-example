---
name: 'Fréchet–Urysohn one-point compactifications of meta-Lindelöf collectionwise Hausdorff W-spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.w-space, ~arg1.collectionwise-hausdorff, ~arg1.meta-lindelof, ~arg1.t-half, result.frechet-urysohn]
  - [~arg1.w-space, ~arg1.collectionwise-hausdorff, ~arg1.meta-lindelof, ~arg1.fixed-point-property, result.frechet-urysohn]
  - [~arg1.w-space, ~arg1.collectionwise-hausdorff, ~arg1.meta-lindelof, ~arg1.t0, ~arg1.torsion-homeomorphism-group, ~arg1.finitely-many-orbits, result.frechet-urysohn]
  - [~arg1.w-space, ~arg1.collectionwise-hausdorff, ~arg1.meta-lindelof, ~arg1.t0, ~arg1.has-dispersion-point, result.frechet-urysohn]
  - [~arg1.w-space, ~arg1.collectionwise-hausdorff, ~arg1.meta-lindelof, ~arg1.t0, ~arg1.countably-metacompact, result.frechet-urysohn]
status: lean
lean: TopologyByExample.WSpace.frechet_meta
lean_proof: >-
  ⟨fun w c m d ↦ @TopologyByExample.WSpace.frechet_meta X t w c m (TopologyByExample.THalfSpace.closedPoint d),
  fun w c m d ↦ @TopologyByExample.WSpace.frechet_meta X t w c m
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t d),
  fun w c m z g d ↦ @TopologyByExample.WSpace.frechet_meta X t w c m
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_orbit_points X t z g d),
  fun w c m z d ↦ @TopologyByExample.WSpace.frechet_meta X t w c m
  (@TopologyByExample.closed_specialisation_dispersion_point X t z d),
  fun w c m z d ↦ @TopologyByExample.WSpace.frechet_meta X t w c m
  (@TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.metaLindelof X t z d m).pts⟩
---
## Statement

Let $X$ be a [meta-Lindelöf](../properties/meta-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
Its [one-point compactification](../operators/one-point-compactification.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
under any of the following conditions on $X$.

* It is [$T_{1/2}$](../properties/t-half.md).
* It has the [fixed-point property](../properties/fixed-point-property.md).
* It is [$T_0$](../properties/t0.md) and its homeomorphism group is
  [torsion](../properties/torsion-homeomorphism-group.md) with
  [finitely many orbits](../properties/finitely-many-orbits.md).
* It is $T_0$ and has a [dispersion point](../properties/has-dispersion-point.md).
* It is $T_0$ and [countably metacompact](../properties/countably-metacompact.md).

## Proof

Every point specialises to a closed point in each case. This follows
from the [$T_{1/2}$ property](t-half-closed-specialisations.md), the
[fixed-point property](fixed-point-property-closed-specialization.md),
the [minimal specialisation argument](torsion-finite-orbits-minimal-specialisation.md)
under $T_0$, the [dispersion point argument](dispersion-point-t0-closed-specialisations.md),
or [countable metacompactness together with meta-Lindelöfness](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md),
respectively.

The closure of any countable set is separable and inherits
meta-Lindelöfness by restricting refinements of covers extended by
the open complement. Hence it is
[Lindelöf](meta-lindelof-separable-implies-lindelof.md).
The [Fréchet–Urysohn property of $X$](w-space-implies-frechet-urysohn.md)
gives countable tightness, which
[passes to the compactification](one-point-meta-lindelof-countable-properties.md).
Apply the [separable subspace argument](one-point-w-space-separable-support.md). $\blacksquare$
