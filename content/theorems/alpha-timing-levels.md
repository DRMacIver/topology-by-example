---
name: 'Arbitrarily many distinct levels between $\alpha_3$ and $\alpha_2$'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4, countable, almost-discrete, t2, strongly-frechet-urysohn, frechet-urysohn]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Timing.last_stage
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
For $d\ge1$, let $L_d$ ask for [converging replies](alpha-timing-katetov.md)
on a set positive for the [$d$-fold Fubini power](alpha-timing-fubini-order.md)
of $\mathrm{Fin}$.
Thus $L_1$ is [$\alpha_4$](../properties/alpha-4.md),
$L_2$ is [$\alpha_3$](../properties/alpha-3.md) and $L_3$ is
the [cube rule](alpha-timing-cube.md).

For every $d\ge1$ there is a [countable](../properties/countable.md)
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space $X$ with
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
[countable power](../operators/countable-power.md) in which $L_m$
holds globally exactly for $m\le d$. This space fails
[$\alpha_2$](../properties/alpha-2.md). At its nonisolated point
one disjoint converging array has the $(d+1)$-fold power of
$\mathrm{Fin}$ as each of its [three row ideals](alpha-timing-projection.md).

## Proof

The [finite Fubini powers](alpha-timing-fubini-order.md) increase
strictly in the Katětov order. Thus the $(d+1)$-fold power does
not reduce to the $d$-fold power. Use the
[projection model](alpha-timing-projection.md) for these two ideals,
the former as $I$ and the latter as every $J_b$.

The model satisfies $L_d$ and fails $L_{d+1}$ at its corner.
[Reindexing](alpha-timing-katetov.md) gives every earlier stage and
excludes every later one. Since $\alpha_2$ permits a converging
reply at every time, it would imply every stage. $\blacksquare$

In particular $d=2$ gives $\alpha_3$ without the cube rule, and
$d=3$ gives the cube rule without $\alpha_2$.
