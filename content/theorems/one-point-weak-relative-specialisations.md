---
name: 'σ-relative compactness from specialisations and a weak base at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-first-countable, ~arg1.lindelof, ~arg1.r0, arg1.sigma-relatively-compact]
  - [~result.weakly-first-countable, ~arg1.lindelof, ~arg1.t-half, arg1.sigma-relatively-compact]
  - [~result.weakly-first-countable, ~arg1.lindelof, ~arg1.fixed-point-property, arg1.sigma-relatively-compact]
  - [~result.weakly-first-countable, ~arg1.lindelof, ~arg1.has-countable-dispersion-set, arg1.sigma-relatively-compact]
  - [~result.weakly-first-countable, ~arg1.lindelof, ~arg1.torsion-homeomorphism-group, ~arg1.finitely-many-orbits, arg1.sigma-relatively-compact]
  - [~result.weakly-first-countable, ~arg1.van-douwen-d-space, arg1.sigma-relatively-compact]
status: lean
lean: TopologyByExample.OnePointTests.sigma_of_exceptions
lean_proof: >-
  ⟨fun w l r ↦ @TopologyByExample.OnePointTests.sigma_lindelof_r0 X t w l r,
  fun w l h ↦ @TopologyByExample.OnePointTests.sigma_tHalf X t w l h,
  fun w l f ↦ @TopologyByExample.OnePointTests.sigma_fixed X t w l f,
  fun w l d ↦ @TopologyByExample.OnePointTests.sigma_dispersion X t w l d,
  fun w l g f ↦ @TopologyByExample.OnePointTests.sigma_orbits X t g f w l,
  fun w h ↦ @TopologyByExample.OnePointTests.sigma_dSpace X t w h⟩
---
## Statement

Suppose the [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [weakly first countable](../properties/weakly-first-countable.md).
If $X$ is [Lindelöf](../properties/lindelof.md), each of the following
conditions suffices for $X$ to be
[σ-relatively compact](../properties/sigma-relatively-compact.md).

* $X$ is [$R_0$](../properties/r0.md) or [$T_{1/2}$](../properties/t-half.md).
* $X$ has the [fixed-point property](../properties/fixed-point-property.md).
* $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
* Its homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
  and has [finitely many orbits](../properties/finitely-many-orbits.md).

The same conclusion holds for a
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
without assuming Lindelöfness.

## Proof

Apply the [relative compactness test](one-point-weak-relative-stages.md).
In the $R_0$ case a singleton closure consists of indistinguishable
points, so is compact. In the [$T_{1/2}$ case](t-half-closed-specialisations.md)
and the [fixed-point case](fixed-point-property-closed-specialization.md)
every singleton closure contains a closed point.
Any singleton closure missing a dispersion set is a connected subset
of its totally disconnected complement, hence a singleton.
For the last case use [descent through the orbits](torsion-finite-orbits-compact-specialisation.md).

Finally, in a D-space each point
[specialises to a closed point](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md).
The weak base gives [countable extent](one-point-weak-first-countability.md),
so the space is [Lindelöf](countable-extent-van-douwen-d-space-implies-lindelof.md).
$\blacksquare$
