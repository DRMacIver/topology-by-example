---
name: 'Timing tests in the third gap and preimages of a free ultrafilter'
kind: general
concerns:
  properties: [alpha-2, alpha-3, countable, t2, almost-discrete, strongly-frechet-urysohn, frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.Ultra.third_model
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Fix a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
$q$ on $\mathbb N$ with [dual ideal](alpha-tests-first-gap.md)
$D_q$.

There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space satisfying
[$\alpha_3$](../properties/alpha-3.md) and failing
[$\alpha_2$](../properties/alpha-2.md), with
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
[countable power](../operators/countable-power.md). Its nonisolated
point is an [optimal realisation](alpha-triple-realization.md)
of $(D_q,D_q,D_q)$. Thus it displays this triple and passes exactly
the tail and infinite-intersection rules allowed by the triple.

## Proof

*The model.* Each infinite set has an infinite subset outside $q$,
obtained by splitting it into two infinite parts. Thus $D_q$ is tall
and the [realisation with strongly Fréchet–Urysohn countable
power](alpha-triple-realization.md) applies.

*The $\alpha$-properties.* Given a countable family of infinite
sets, one $L\notin q$ meets each infinitely. For a nonempty family
visit each set infinitely often,
choosing two fresh points at each visit. The sets of first and
second choices are disjoint, so one lies outside $q$. For the
empty family use $L=\emptyset$. These facts give the
[test for $\alpha_3$](alpha-triple-tests.md), while properness
of $D_q$ rules out $\alpha_2$. There are no converging rows at
isolated points. $\blacksquare$

## Point replies and infinite intersections

For a proper ideal $J$ on $\mathbb N$ containing the finite sets,
consider the following two tests at $x$.

* [Point replies](alpha-timing-katetov.md) ask for a converging
  choice on some set of times outside $J$, given any sequence of
  offers at $x$.
* [Infinite intersections](alpha-triple-infinite.md) ask, given
  any array converging to $x$, for some $E\notin J$ and a single set
  converging to $x$ that meets each row indexed by $E$ infinitely.

At any optimal realisation of $(D_q,D_q,D_q)$ each test fails
precisely when $D_q\le_K J$ in the [Katětov order](alpha-timing-katetov.md).

*The reduction forces failure.* An array with hit ideal $D_q$
prevents point replies by the
[Katětov criterion](alpha-timing-katetov.md). Infinite intersections
would suffice for point replies, since on a disjoint array they give
ordinary hits on a set outside $J$.

*Absence of a reduction gives both tests.* Use the
[mixed test](alpha-triple-infinite.md). Given $g$ and $b_n\in D_q$,
choose $M\in D_q$ with $E=g^{-1}[M]\notin J$ since $g$ does not
witness a reduction. Take $L\notin q$ meeting all infinite $b_n$
infinitely, as above. Then $M,L,E$ pass the test. By
[optimality](alpha-triple-realization.md) we have infinite intersections
and hence point replies. $\blacksquare$

For $J=D_p$ this failure condition reads $q\le_{\rm RK}p$.
Indeed $f$ witnesses $D_q\le_K D_p$ precisely when
$D_q\subseteq D_{f_*p}$. Maximality makes this equality, or
$q=f_*p$. The [first-gap model](alpha-tests-first-gap.md) for
tails gives the reverse order $p\le_{\rm RK}q$. $\blacksquare$
