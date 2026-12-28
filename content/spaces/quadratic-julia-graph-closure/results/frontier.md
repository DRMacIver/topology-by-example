---
name: 'Taking the frontier after forming the graph'
status: lean
lean: TopologyByExample.closure_quadraticJuliaGraph
order: 1
---
## Statement

The closure of the Julia graph $\mathcal J$ is the frontier
of the [filled graph](../../filled-quadratic-julia-graph/index.md)
$\mathcal K$.

## Proof

*From left to right.* Each point $(c,z)$ with $z\in\partial K_c$
lies in $\mathcal K$ and is approached by points outside it, even
keeping $c$ fixed. The frontier is closed.

*From right to left.* The [fibre description](fibres.md) leaves only
the points $(c,z)$ with $c\in\partial M$ and $z\in K_c$ to consider.
The [fixed starting point theorem](../../mandelbrot-boundary/results/fixed-start.md)
gives parameters $b$ arbitrarily close to $c$ with $z\in J_b$. $\blacksquare$
