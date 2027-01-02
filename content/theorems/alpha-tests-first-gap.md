---
name: 'Tail tests in the first gap and images of a free ultrafilter'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, countable, t2, almost-discrete, strongly-frechet-urysohn, frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.Ultra.first_model
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Fix a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
$q$ on $\mathbb N$. Write
$$
 D_q=\{A\subseteq\mathbb N:A\notin q\}
$$
for its *dual ideal*. The *Rudin–Keisler order* is given by
$p\le_{\rm RK}q$ when $p=f_*q$ for some $f:\mathbb N\to\mathbb N$,
where $E\in f_*q$ means $f^{-1}[E]\in q$.

Write $U=\mathcal P(\mathbb N)$.
There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space satisfying
[$\alpha_{1.5}$](../properties/alpha-1-5.md) and failing
[$\alpha_1$](../properties/alpha-1.md), with
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
[countable power](../operators/countable-power.md).
Its nonisolated point is an [optimal realisation](alpha-triple-realization.md)
of $(D_q,U,U)$. Thus it displays this triple and passes exactly
the tail and infinite-intersection rules allowed by the triple.

## Proof

*The model.* Apply the [realisation with strongly Fréchet–Urysohn
countable power](alpha-triple-realization.md), available since
$U$ is tall. For a disjoint sequence in $D_q$, the even and odd
subunions are disjoint. At least one lies outside $q$. Thus $D_q$
admits infinite disjoint subunions but is proper, giving the stated
[$\alpha$-profile](alpha-triple-tests.md) at the nonisolated point.
There are no converging rows at isolated points. $\blacksquare$

## Tail tests

For a proper ideal $J$ on $\mathbb N$ containing the finite sets,
write $J^+$ for the sets outside $J$. The [tail test](alpha-triple-tails.md)
for $J^+$ asks that for every disjoint array of rows converging to
$x$ there be some $E\notin J$ and one converging set containing
almost all of each row indexed by $E$.

At any optimal realisation of $(D_q,U,U)$ this test fails exactly
when
$$
 J=D_p\quad\text{for some free }p\le_{\rm RK}q.
$$
In particular every nonmaximal ideal gives a successful test here.

*Failure gives an image.* Since the second ideal is full, the
[timing criterion](alpha-triple-timing.md) identifies failure with
the existence of disjoint $a_n\in D_q$ such that
$\bigcup_{n\in E}a_n\in q$ for every $E\notin J$.
Map every $a_n$ to $n$ and extend this map arbitrarily to $f$
on all of $\mathbb N$. Every $E\notin J$ belongs to $p=f_*q$,
so $D_p\subseteq J$.

A dual ideal is maximal. Indeed, for each set outside it the
complement belongs to it, so adjoining that set generates the whole
power set. Thus $J=D_p$, and $p$ is free because $J$ contains
all finite sets.

*An image gives failure.* If $J=D_p$ and $p=f_*q$, take
$a_n=f^{-1}[\{n\}]$. These sets are disjoint and outside $q$
since $p$ is free. Every union indexed by an $E\notin J$ belongs
to $q$, so the subunion test fails. $\blacksquare$
