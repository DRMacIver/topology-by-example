---
name: 'The full transversal dichotomy with $\alpha_3$ and failure of $\alpha_2$'
kind: general
concerns:
  properties: [full-transversal-dichotomy, alpha-3, alpha-2, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Transversal.Third.exists_space
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) space $X$
that satisfies the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and [$\alpha_3$](../properties/alpha-3.md) and
[fails $\alpha_2$](../properties/alpha-2.md). Both $X$ and its
[countable power](../operators/countable-power.md) are
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).

## Proof

Take the [Fréchet–Urysohn space with these selections at its
nonisolated point](transversal-third-point.md). At every other
point the singleton is a neighbourhood, so no countably infinite
set converges there. Thus the full dichotomy and $\alpha_3$ hold
everywhere, and failure of $\alpha_2$ at the nonisolated point
gives failure in $X$.

Since [$\alpha_3$ implies $\alpha_4$](alpha-3-implies-alpha-4.md),
the [Fréchet–Urysohn property together with $\alpha_4$](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md)
makes $X$ strongly Fréchet–Urysohn. The construction already gives
this property for its countable power. $\blacksquare$
