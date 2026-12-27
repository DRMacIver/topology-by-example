---
name: 'The only common point of the filled Julia sets'
status: lean
lean: TopologyByExample.iInter_filledJuliaSet_frontier_mandelbrotSet
order: 53
---
## Statement

Over the Mandelbrot boundary the filled Julia sets have just one common point.
$$
 \bigcap_{c\in\partial M} K_c=\{0\}.
$$

## Proof

A common point $z$ gives $\partial M_0\subseteq M_z$ for the
[marked parameter sets](../../../families/marked-mandelbrot-sets/index.md).
By [comparison](../../../families/marked-mandelbrot-sets/results/comparison.md)
this forces $z=0$. Conversely $0$ belongs to every $K_c$ with
$c\in\partial M$ since $M$ is closed. $\blacksquare$
