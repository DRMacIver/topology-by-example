---
name: 'Strong star-Lindelöfness from weak first countability at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-first-countable, ~arg1.r0, arg1.strongly-star-lindelof]
  - [~result.weakly-first-countable, ~arg1.locally-relatively-compact, arg1.strongly-star-lindelof]
  - [~result.weakly-first-countable, ~arg1.torsion-homeomorphism-group, ~arg1.finitely-many-orbits, arg1.strongly-star-lindelof]
status: lean
lean: TopologyByExample.OnePointTests.strong_star_of_points
lean_proof: >-
  ⟨fun w r ↦ @TopologyByExample.OnePointTests.strong_star_r0 X t w r,
  fun w l ↦ @TopologyByExample.OnePointTests.strong_star_relative X t w l,
  fun w g f ↦ @TopologyByExample.OnePointTests.strong_star_orbits X t g f w⟩
---
## Statement

Suppose the [one-point compactification](../operators/one-point-compactification.md)
of $X$ is [weakly first countable](../properties/weakly-first-countable.md).
Then $X$ is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md)
under any one of the following hypotheses.

* $X$ is [$R_0$](../properties/r0.md).
* $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).
* Its homeomorphism group is [torsion](../properties/torsion-homeomorphism-group.md)
  and has [finitely many orbits](../properties/finitely-many-orbits.md).

## Proof

In an $R_0$ space all points in a singleton closure are topologically
indistinguishable, so that closure is compact. In a locally relatively
compact space each point lies in a closed compact neighbourhood which
contains its closure. In the third case every singleton closure
[contains a point with compact closure](torsion-finite-orbits-compact-specialisation.md).

Given an open cover, choose a [set with full star](separated-star-selection.md)
meeting each cover member in at most one point. It meets each compact
set in finitely many points, since finitely many cover members suffice
there. It is [therefore countable](one-point-weak-compact-specialisations.md).
$\blacksquare$
