---
name: 'The largest locally connected open subspace'
status: lean
lean: TopologyByExample.openLocallyConnectedLocus_quadraticJuliaGraph
order: 5
---
## Statement

The largest open subspace of $\mathcal J$ that is locally connected is
$\{(c,z)\in\mathcal J:c\in\operatorname{int}M\}$.

## Proof

*The open subspace.* Every [interior parameter](../../mandelbrot-interior/results/attraction.md)
has an attracting cycle. Its [Julia set is locally connected](../../../families/quadratic-julia-sets/results/attracting-landing.md).
The [product charts](../../../families/quadratic-julia-sets/results/product.md)
over open discs in the interior therefore give local connectedness
throughout this subspace.

*Maximality.* No open locally connected subspace can meet a fibre over
an [exterior parameter](../locally-connected.md). Its projection is
[open](projection.md), so it lies in the interior of $M$. $\blacksquare$
