---
name: Filled Julia graph over the Mandelbrot boundary
aliases: [bounded orbits over the Mandelbrot boundary]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.BoundaryFilledJuliaGraph.nonempty}
lean:
  type: TopologyByExample.BoundaryFilledJuliaGraph
  module: TopologyByExample.Spaces.Mandelbrot.GraphSpaces
forms:
  subject: the filled Julia graph over the Mandelbrot boundary
---
## Definition

Let $f_c(z)=z^2+c$ and $K_c=\{z\in\mathbb C:(f_c^n(z))_{n\ge0}\text{ is bounded}\}$.
Write $B=\partial\{c:0\in K_c\}$ for the [Mandelbrot boundary](../mandelbrot-boundary/index.md).
The **filled Julia graph over the Mandelbrot boundary** is the subspace
$$
\mathcal K_B=\{(c,z)\in\mathbb C^2:c\in B,\ z\in K_c\}.
$$

## Description

This [compact](compact.md) [connected](connected.md) set contains
the [Julia graph over $B$](../boundary-quadratic-julia-graph/index.md)
and is the [closure of the points added](results/added.md)
when the full Julia graph is closed in $\mathbb C^2$.
A [retraction](../boundary-quadratic-julia-graph/results/retract.md) onto $B$ gives
uncountable [rational first homology](../boundary-quadratic-julia-graph/results/rational.md).
