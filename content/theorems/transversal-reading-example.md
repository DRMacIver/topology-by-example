---
name: 'A countable strongly Fréchet–Urysohn space with $\alpha_{1.5}$ and without $\alpha_1$ from even digits'
kind: general
concerns:
  properties: [countable, t2, almost-discrete, frechet-urysohn, strongly-frechet-urysohn, alpha-1, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.Transversal.Readings.example_half
---
## Statement

Assume the [reading hypothesis](transversal-reading-codes.md)
and suppose the [bounding number](bounding-dominating-splitting-numbers.md)
equals the continuum, $\mathfrak b=\mathfrak c$.

There is a countable Hausdorff [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space with [exactly one nonisolated point](../properties/almost-discrete.md).
This space is [strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md),
has [$\alpha_{1.5}$](../properties/alpha-1-5.md) and
[fails $\alpha_1$](../properties/alpha-1.md).

## Proof

Take a single family $D$ witnessing the reading hypothesis.
Its arithmetic closure and domination, together with
$\mathfrak b=\mathfrak c$, give a
[family of tests controlling heights and probabilities](transversal-reading-schedule.md).
Use the [grid tested by their graphs](transversal-reading-grid.md).
It is countable, Hausdorff and Fréchet–Urysohn, with the corner
as its only nonisolated point.

Since $D$ reads every set of natural numbers,
[$\alpha_{1.5}$ holds at the corner](transversal-reading-half.md).
It holds at isolated points vacuously since no infinite set
converges to such a point. But
[the columns witness failure of $\alpha_1$](transversal-reading-one.md).

The implications from
[$\alpha_{1.5}$ to $\alpha_2$](alpha-1-5-implies-alpha-2.md),
[from $\alpha_2$ to $\alpha_3$](alpha-2-implies-alpha-3.md) and
[from $\alpha_3$ to $\alpha_4$](alpha-3-implies-alpha-4.md)
give $\alpha_4$. The
[strong Fréchet–Urysohn property follows](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md).
$\blacksquare$
