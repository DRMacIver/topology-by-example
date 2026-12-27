---
name: 'Where a whole filled fibre lies on the frontier'
status: lean
lean: TopologyByExample.mem_frontier_quadraticFilledJuliaGraph_iff
order: 2
---
## Statement

The fibre at $c$ of the frontier of the filled graph is $K_c$ for
$c\in\partial M$ and $J_c$ otherwise.

## Proof

The [filled graph is closed](../../filled-quadratic-julia-graph/locally-compact.md)
and its frontier contains every $\{c\}\times J_c$ by varying only $z$.

*Over the parameter boundary.* The [fixed starting point theorem](../../mandelbrot-boundary/results/fixed-start.md)
places every $(c,z)$ with $z\in K_c$ in the closure of the Julia graph,
hence in the closed frontier.

*Elsewhere.* The [ambient motion](../../../families/quadratic-julia-sets/results/ambient-motion.md)
near $c$ gives a homeomorphism $(b,z)\mapsto(b,H_b(z))$ of a product
of a disc with the plane. It takes the product with $K_c$ onto the
part of the filled graph over the disc, fixing the central fibre.
Thus all points of $\operatorname{int}K_c$ there give interior points
of the graph. $\blacksquare$
