---
name: 'Realising the full transversal dichotomy test for any free ultrafilter'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-3, alpha-2, countable, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.Third.of_ultrafilter
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Let $q$ be a [free ultrafilter](../glossary/filter-and-ultrafilter.md)
on $\mathbb N$ with [dual ideal](alpha-tests-first-gap.md)
$J=\{L\subseteq\mathbb N:L\notin q\}$.

There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
Its unique nonisolated point $x$ has the following properties.

* It is an [optimal realisation](alpha-triple-realization.md)
  of the triple $(J,J,J)$.
* It satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
  if and only if $q$ is a [$P$-point](../glossary/p-point.md).
* It satisfies [$\alpha_3$](../properties/alpha-3.md) and
  [fails $\alpha_2$](../properties/alpha-2.md).

## Proof

*The matrix.* The ideal $J$ is proper and contains all finite
sets. It is tall, since splitting any infinite set into two
infinite parts gives at least one part outside $q$. Apply the
[construction with three bounds](alpha-triple-construction.md)
with $B=H=T=J$. It gives a countable Hausdorff almost discrete
space with strongly Fréchet–Urysohn countable power. The space
itself is Fréchet–Urysohn by
[passing to constant sequences](alpha-timing-matrix.md).
At the corner $x$ it
[attains every compatible selection rule](alpha-triple-timing.md),
giving optimality. The [criterion on the column labels](transversal-third-criterion.md)
gives the equivalence with the $P$-point property.

*The two selections.* By optimality it suffices to apply the
[tests on the prescribed triple](alpha-triple-tests.md). As in the
[ultrafilter test for $\alpha_3$](alpha-tests-third-gap.md), for
each sequence of infinite subsets of $\mathbb N$ there is a member
of $J$ meeting every set in the sequence infinitely. Together with
tallness, this gives $\alpha_3$. The test for $\alpha_2$ fails
because its middle ideal would have to contain $\mathbb N$.
$\blacksquare$
