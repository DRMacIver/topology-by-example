---
name: 'The $\alpha$-properties at infinity via coherence and unique sequential limits'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.hemicompact, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-4, result.alpha-4]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-1, result.alpha-1]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-1-5, result.alpha-1-5]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-2, result.alpha-2]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-3, result.alpha-3]
  - [~arg1.strategically-k-menger, ~arg1.k1-space, ~result.unique-sequential-limits, ~result.coherent, ~arg1.alpha-4, result.alpha-4]
status: lean
lean: TopologyByExample.OnePointTests.avoids_coherent
lean_proof: >-
  ⟨fun h u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .one,
  fun h u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .half,
  fun h u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .two,
  fun h u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .three,
  fun h u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inl h) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .four,
  fun g k u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .one,
  fun g k u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .half,
  fun g k u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .two,
  fun g k u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .three,
  fun g k u c ↦ @TopologyByExample.OnePointTests.alpha_of_test X t (.inr ⟨g, k⟩) (@TopologyByExample.OnePointTests.avoids_coherent X t u c) .four⟩
---
## Statement

Let the [one-point compactification](../operators/one-point-compactification.md)
$X^*$ have [unique sequential limits](../properties/unique-sequential-limits.md).
Suppose $X^*$ is also [coherent](../properties/coherent.md).

Assume that $X$ is either [hemicompact](../properties/hemicompact.md) or
a [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md).

Each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md), [$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and [$\alpha_4$](../properties/alpha-4.md)
passes from $X$ to $X^*$.

## Proof

Let a countably infinite row $S$ converge to $\infty$, and let $K$
be compact in $X$. The set $S\cup\{\infty\}$ is compact, since a
member of an open cover containing $\infty$ leaves only finitely many
points uncovered. The space $X^*$ is [$T_1$](unique-sequential-limits-implies-t1.md),
so all subsets are saturated. By coherence,
$$S\cap K=(S\cup\{\infty\})\cap K$$
is compact. It is countable and hence
[sequentially compact](compact-countable-implies-sequentially-compact.md).

If the intersection were infinite, a sequence of distinct points in
it would tend to $\infty$ and have a subsequence tending to an ordinary
point. This contradicts uniqueness, so the
[compact-finiteness test](one-point-alpha-compact-finite-test.md) applies. $\blacksquare$
