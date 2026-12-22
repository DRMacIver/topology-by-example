---
name: 'Sums with a scattered summand of infinite Cantor–Bendixson rank'
kind: transfer
operator: sum
clauses:
- - ~arg1.scattered
  - arg1.finite-cantor-bendixson-rank
  - ~result.finitely-many-orbits
- - ~arg2.scattered
  - arg2.finite-cantor-bendixson-rank
  - ~result.finitely-many-orbits
status: lean
lean: TopologyByExample.not_finitelyManyOrbits_sum
lean_proof: '⟨fun h1 h3 ↦ Classical.by_contradiction fun h2 ↦ by let _ := h1; exact TopologyByExample.not_finitelyManyOrbits_sum_left h2 h3, fun h1 h3 ↦ Classical.by_contradiction fun h2 ↦ by let _ := h1; exact TopologyByExample.not_finitelyManyOrbits_sum h2 h3⟩'
---
## Statement

If one of $X$ and $Y$ is [scattered](../properties/scattered.md) and does not have [finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md), then the [disjoint sum](../operators/sum.md) $X \sqcup Y$ does not have [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).

## Proof

Suppose that $Y$ is scattered and does not have finite Cantor–Bendixson rank. For a space $Z$ let $Z^{(0)} = Z$ and let $Z^{(n+1)}$ be the set of points of
$Z^{(n)}$ that are not isolated in $Z^{(n)}$. The sets $Y^{(n)}$ are nonempty, and since $Y$ is scattered, $Y^{(n)}$ has an
isolated point $y_n$ for each $n$. So $y_n \in Y^{(n)} \setminus Y^{(n+1)}$. Since $Y$ is open in $Z = X \sqcup Y$, we have $Z^{(n)} \cap Y = Y^{(n)}$ for all $n$ by induction, and so
$y_n \in Z^{(n)} \setminus Z^{(n+1)}$. Homeomorphisms of $Z$ preserve each set $Z^{(n)}$. Hence the points $y_n$ lie in different
orbits. Exchanging the roles of $X$ and $Y$ gives the other case. $\blacksquare$
