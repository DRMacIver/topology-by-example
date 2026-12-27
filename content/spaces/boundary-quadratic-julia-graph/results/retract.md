---
name: 'A fixed-point section over the boundary'
status: lean
lean: TopologyByExample.overMandelbrotBoundary.retract
order: 1
---
## Statement

For any relation $R\subseteq\mathbb C^2$ containing the
[Julia graph](../../quadratic-julia-graph/index.md), the projection
$R\cap(B\times\mathbb C)\to B$ has a continuous section consisting of
fixed points of $f_c$.

## Proof

Restrict the [right fixed point](../../mandelbrot-set/results/right-fixed-point.md)
$\beta(c)$ to $B$. Then $c\mapsto(c,\beta(c))$ takes values in the
Julia graph over $B$, and the first projection recovers $c$. $\blacksquare$
