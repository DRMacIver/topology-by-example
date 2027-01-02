---
name: 'A point with the full transversal dichotomy and $\alpha_3$ where $\alpha_2$ fails'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-3, alpha-2, countable, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.Third.exists_point
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$ whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
The unique nonisolated point of $X$ satisfies the
[full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and [$\alpha_3$](../properties/alpha-3.md) and
[fails $\alpha_2$](../properties/alpha-2.md).

## Proof

Under $\mathfrak p=\mathfrak c$ there is a free
[$P$-point ultrafilter](../glossary/p-point.md) $q$ on $\mathbb N$.
The [construction with three bounds](alpha-triple-construction.md)
supplies one on taking the first two ideals to be the finite
sets and the last to be $\mathcal P(\mathbb N)$. The first is
proper and the last is tall.

Now use $q$ on the column labels in the
[realisation for a prescribed free ultrafilter](transversal-third-ultrafilter.md).
The nonisolated point has $\alpha_3$ and fails $\alpha_2$, and
the $P$-point property of $q$ gives the full dichotomy there.
$\blacksquare$
