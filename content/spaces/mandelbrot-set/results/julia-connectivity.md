---
name: 'Recovering the set from locally connected Julia sets'
status: lean
lean: TopologyByExample.closure_locallyConnected_juliaSet
order: 9
---
## Statement

Write $J_c$ for the [Julia set](../../../families/quadratic-julia-sets/index.md)
of $f_c$. Then
$$
\overline{\{c:J_c\text{ is locally connected}\}}=M.
$$

## Proof

Outside $M$ the Julia set is a [Cantor set](../../../families/quadratic-julia-sets/results/cantor.md),
hence fails to be locally connected. As $M$ is closed the left side lies in $M$.
Every parameter in the [interior](../../mandelbrot-interior/results/attraction.md)
has an attracting cycle, so its [Julia set is locally connected](../../../families/quadratic-julia-sets/results/attracting-landing.md).
Now use [density of the interior](closed-interior.md) in $M$. $\blacksquare$
