---
name: 'Retracts over subsets of the Mandelbrot set'
status: lean
lean: TopologyByExample.exists_juliaGraph_section
order: 6
---
## Statement

For any $A\subseteq M$ and $R\supseteq\mathcal J$ the projection
$R\cap(A\times\mathbb C)\to A$ admits a continuous section through
fixed points of the quadratics.

## Proof

The [right fixed point](../../mandelbrot-set/results/right-fixed-point.md)
$\beta(c)$ lies in $J_c$ and varies continuously on $M$. Restricting
$c\mapsto(c,\beta(c))$ to $A$ gives the required section. $\blacksquare$
