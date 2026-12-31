---
name: 'The $\alpha$-properties at infinity for hemicompact nodec spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.nodec, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.nodec, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.nodec, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.nodec, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.nodec, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.avoids_nodec
lean_proof: >-
  ⟨fun h u n ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_nodec X t u n) .one,
  fun h u n ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_nodec X t u n) .half,
  fun h u n ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_nodec X t u n) .two,
  fun h u n ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_nodec X t u n) .three,
  fun h u n ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_nodec X t u n) .four⟩
---
## Statement

Let $X$ be [hemicompact](../properties/hemicompact.md)
and [nodec](../properties/nodec.md).
Let its [one-point compactification](../operators/one-point-compactification.md)
$X^*$ have [unique sequential limits](../properties/unique-sequential-limits.md).

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

The nodec property is hereditary, since a set nowhere dense in a
subspace is nowhere dense in the ambient space. Thus each compact
subset of $X$ is
[sequentially compact](nodec-countably-compact-imply-sequentially-compact.md).
By the [sequential compactness test](one-point-alpha-sequential-compact-test.md)
each countably infinite set converging to $\infty$ meets every compact subset of $X$
finitely. Apply the [compact-finiteness test](one-point-alpha-compact-finite-test.md). $\blacksquare$
