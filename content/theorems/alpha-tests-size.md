---
name: 'The exact number of ideal timing tests for $\alpha_1$ and $\alpha_2$'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, countable, almost-discrete, t2, strongly-frechet-urysohn, frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.Ultra.tests_card
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
For a family $\mathcal F$ of proper ideals on $\mathbb N$ containing
all finite sets, use the positive sets of each ideal as allowed
sets of times. A family of tests *detects* a property if at any
point of any space passing every test implies the property there.

In each of the following three cases, if the tests of
$\mathcal F$ detect the indicated property, then
$|\mathcal F|=2^{\mathfrak c}$.

| Tests | Property detected |
| --- | --- |
| [Tails](alpha-tests-first-gap.md) | [$\alpha_1$](../properties/alpha-1.md) |
| [Point replies](alpha-tests-third-gap.md) | [$\alpha_2$](../properties/alpha-2.md) |
| [Infinite intersections](alpha-tests-third-gap.md) | $\alpha_2$ |

## Proof

*Finding a missed maximal ideal.* There are at most
$2^{\mathfrak c}$ ideals on $\mathbb N$. Suppose
$|\mathcal F|<2^{\mathfrak c}$. For fixed $J\in\mathcal F$
and $f:\mathbb N\to\mathbb N$ there is at most one
[free ultrafilter](../glossary/filter-and-ultrafilter.md) $q$
whose [dual ideal](alpha-tests-first-gap.md) satisfies $D_q\le_K J$
via $f$ in the [Katětov order](alpha-timing-katetov.md).
Indeed $D_q=\{A:f^{-1}[A]\in J\}$ by maximality. There are fewer
than $2^{\mathfrak c}$ such pairs $(J,f)$, since for nonempty
$\mathcal F$ their number is $\max(|\mathcal F|,\mathfrak c)$.
Choose one of the [$2^{\mathfrak c}$ free selective
ultrafilters](alpha-tests-selective.md) as $q$ so that
$D_q\not\le_K J$ for every $J\in\mathcal F$.

*Failure of detection.* The [covering criterion](alpha-tests-cofinal.md)
now excludes both kinds of detection of $\alpha_2$. For $\alpha_1$
take the [tail model](alpha-tests-first-gap.md) for $q$. It fails
$\alpha_1$ at its nonisolated point, but the only ideals whose
tail test fails there are $D_p$ with $p$ a free image of $q$.
Since $q$ is selective, $q$ is then [also an image of $p$](alpha-tests-selective.md),
giving [$D_q\le_K D_p$](alpha-tests-third-gap.md). Hence every
member of $\mathcal F$ passes. $\blacksquare$

## One family attaining the bound

The maximal ideals $D_p$ for free ultrafilters $p$ detect
$\alpha_2$ by the [covering criterion](alpha-tests-cofinal.md).
If $\alpha_1$ fails, a disjoint array has proper
[cofinite ideal](alpha-triple-tails.md) $B$. Extend the filter
of complements of members of $B$ to an ultrafilter $p$, free
since $B$ contains all finite sets. Then $B\subseteq D_p$, so
the tail test for $D_p$ fails. Thus this one family attains the
least size simultaneously in all three cases. $\blacksquare$

## Stronger counterexamples for small families

Suppose $|\mathcal F|<2^{\mathfrak c}$.

1. An [$\alpha_{1.5}$](../properties/alpha-1-5.md) space failing
   $\alpha_1$ passes all the tail tests from $\mathcal F$ and
   every tail test from a nonmaximal ideal.
2. An [$\alpha_3$](../properties/alpha-3.md) space failing
   $\alpha_2$ passes both other kinds of test from $\mathcal F$
   and from every [analytic or coanalytic timing ideal](alpha-tests-meagre.md).

Both examples can be [countable](../properties/countable.md),
[Hausdorff](../properties/t2.md),
[almost discrete](../properties/almost-discrete.md) and
[Fréchet–Urysohn](../properties/frechet-urysohn.md) with
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
[countable power](../operators/countable-power.md).

*The first gap.* Use the tail model in the proof above. It has
$\alpha_{1.5}$ and the failures there all involve maximal ideals.

*The third gap.* The [point-reply model](alpha-tests-third-gap.md)
for the same $q$ passes both point-reply and infinite-intersection
tests for every $J$ with $D_q\not\le_K J$. This includes all of
$\mathcal F$ and also all analytic and coanalytic timing ideals by
the [descriptive obstruction](alpha-tests-meagre.md).

In both examples the tests were checked at the unique nonisolated
point. At isolated points there are no converging rows, and every
offer contains the point itself. $\blacksquare$
