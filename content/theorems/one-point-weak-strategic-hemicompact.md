---
name: 'Hemicompactness from a $k$-Menger strategy, compact saturations and a weak base at infinity'
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.weakly-first-countable, ~arg1.strategically-k-menger, ~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, arg1.hemicompact]
status: lean
lean: TopologyByExample.OnePointTests.hemi_strategy_generated
lean_proof: >-
  fun w g r c f ↦ @TopologyByExample.OnePointTests.hemi_strategy_generated X t w r c f g
---
## Statement

Suppose $X$ is [strategically $k$-Menger](../properties/strategically-k-menger.md)
and its [one-point compactification](../operators/one-point-compactification.md)
is [weakly first countable](../properties/weakly-first-countable.md).
Then $X$ is [hemicompact](../properties/hemicompact.md) if it is
[$R_0$](../properties/r0.md),
[coherent](../properties/coherent.md) and [well-filtered](../properties/well-filtered.md).

## Proof

The strategy makes $X$ [$k$-Menger](strategically-k-menger-implies-k-menger.md),
hence [Menger](k-menger-implies-menger.md) and
[Lindelöf](menger-implies-lindelof.md). Also $X$ is
[weakly first countable](one-point-weak-first-countability.md), hence
[sequential](weakly-first-countable-implies-sequential.md), a
[$k_2$-space](sequential-implies-k2-space.md) and a
[$k_1$-space](k2-space-implies-k1-space.md).

Every compact set has compact closure because its saturation is
[closed and compact](one-point-compact-saturations.md).

Thus every compact subset lies in some member of the
[countable family of relatively compact sets](one-point-weak-relative-stages.md).
By the [strategic compact bound](compact-bounds-strategic-k1.md)
each member lies in a compact set. The resulting countable family
of compact sets is cofinal. $\blacksquare$
