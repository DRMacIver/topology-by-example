---
name: 'Which families of timing ideals detect $\alpha_2$'
kind: general
concerns:
  properties: [alpha-2, alpha-3]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.Ultra.detects_iff
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $\mathcal F$ be any family of proper ideals on $\mathbb N$
containing the finite sets. Use their positive sets as the allowed
times for [point replies or infinite intersections](alpha-tests-third-gap.md).
The following are equivalent.

1. At every point, passing all the point-reply tests for
   $\mathcal F$ implies [$\alpha_2$](../properties/alpha-2.md).
2. At every point, passing all the infinite-intersection tests
   for $\mathcal F$ implies $\alpha_2$.
3. For every [free ultrafilter](../glossary/filter-and-ultrafilter.md)
   $q$ on $\mathbb N$, its [dual ideal](alpha-tests-first-gap.md)
   satisfies $D_q\le_K J$ in the [Katětov order](alpha-timing-katetov.md)
   for some $J\in\mathcal F$.

## Proof

*Covering all maximal ideals suffices.* Suppose 3 holds and all
point-reply tests succeed at $x$. If $\alpha_2$ fails at $x$,
some disjoint array has a proper hit ideal $T$. Indeed, if every
such array could be hit in all rows, repeat each row of any given
array infinitely often and thin all the copies to disjoint infinite
sets before making the hits. This would give infinite intersection
with every original row.

Extend the filter of complements of $T$-sets to an ultrafilter $q$.
It is free since $T$ contains the finite sets. We have $T\subseteq D_q$,
so $T\le_K D_q\le_K J$ for some $J\in\mathcal F$. This contradicts
the [Katětov criterion](alpha-timing-katetov.md). The same conclusion
holds for infinite-intersection tests, since each implies its
point-reply counterpart. This direction needs no extra set theory.

*The tests require coverage.* If $q$ witnesses failure of 3, the
[third-gap model for $q$](alpha-tests-third-gap.md) passes all tests
of both kinds at its nonisolated point and fails $\alpha_2$ there.
$\blacksquare$

## Ultrafilter tests

A family of free ultrafilters is *Rudin–Keisler cofinal* if every
free ultrafilter is an [image](alpha-tests-first-gap.md) of some
family member. Taking $J=D_p$, the positive sets are precisely the
members of $p$. Since [reductions of dual ideals](alpha-tests-third-gap.md)
give $D_q\le_K D_p$ exactly when $q\le_{\rm RK}p$, the family's
tests of either kind detect $\alpha_2$ exactly when it is
Rudin–Keisler cofinal. $\blacksquare$
