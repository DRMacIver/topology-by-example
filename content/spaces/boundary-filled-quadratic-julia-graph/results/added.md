---
name: 'The closure of the added points'
status: lean
lean: TopologyByExample.closure_sdiff_quadraticJuliaGraph
order: 1
---
## Statement

For the [full Julia graph](../../quadratic-julia-graph/index.md),
$$
\overline{\overline{\mathcal J}\setminus\mathcal J}=\mathcal K_B.
$$

## Proof

The [fibre description](../../quadratic-julia-graph-closure/results/fibres.md)
of [the closure](../../quadratic-julia-graph-closure/results/frontier.md)
gives $\overline{\mathcal J}\setminus\mathcal J=\mathcal K_B\setminus\mathcal J_B$.
The right side lies in the [compact](../compact.md) set $\mathcal K_B$.

To approximate a point of $\mathcal J_B$, take a product neighbourhood
$U\times V$. By [open projection](../../quadratic-julia-graph/results/projection.md)
and [density of parabolic parameters](../../mandelbrot-boundary/results/parabolic.md)
there is a parabolic $b\in U$ with $J_b$ meeting $V$.
The [basin](../../../families/filled-quadratic-julia-sets/results/parabolic-basin.md)
gives an interior point of $K_b$. Its backward orbit stays in the interior
and accumulates on $J_b$, so $V$ meets $\operatorname{int}K_b$.
Indeed the backward orbit of $0$ has at least two points since $b\ne0$,
and the [omitted values argument](../../../families/quadratic-julia-sets/results/backward-orbits.md)
applies. Thus $U\times V$ meets $\mathcal K_B\setminus\mathcal J_B$. $\blacksquare$
