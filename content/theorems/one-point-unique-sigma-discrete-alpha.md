---
name: 'The $\alpha$-properties at infinity over $\sigma$-discrete spaces with unique limits in the compactification'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~arg1.sigma-discrete, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.avoids_refinements
lean_proof: >-
  ⟨fun h u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .one,
  fun h u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .half,
  fun h u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .two,
  fun h u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .three,
  fun h u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .four,
  fun g k u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .one,
  fun g k u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .half,
  fun g k u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .two,
  fun g k u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .three,
  fun g k u s ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_refinements X t u (.inr s)) .four⟩
---
## Statement

Let the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ have [unique sequential limits](../properties/unique-sequential-limits.md).
Suppose $X$ is [$\sigma$-discrete](../properties/sigma-discrete.md).

Assume that $X$ is either [hemicompact](../properties/hemicompact.md) or
a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md).

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

Every compact subset inherits a countable cover by discrete subspaces.
It is totally countably compact and hence
[sequentially compact](sigma-discrete-totally-countably-compact-imply-sequentially-compact.md).
By the [sequential compactness test](one-point-alpha-sequential-compact-test.md)
each countably infinite set converging to $\infty$ meets every compact
subset of $X$ finitely. Apply the [compact-finiteness test](one-point-alpha-compact-finite-test.md). $\blacksquare$
