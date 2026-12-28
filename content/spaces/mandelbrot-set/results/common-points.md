---
name: 'The common point of the filled Julia sets'
status: lean
lean: TopologyByExample.iInter_filledJuliaSet_mandelbrotSet
order: 15
---
## Statement

The filled Julia sets over the Mandelbrot set satisfy
$$
 \bigcap_{c\in M} K_c=\{0\}.
$$

## Proof

Every one contains zero by definition. Already the
[intersection over the boundary](../../mandelbrot-boundary/results/common-points.md)
contains only zero, and $\partial M\subseteq M$. $\blacksquare$
