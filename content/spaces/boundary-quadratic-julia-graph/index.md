---
name: Julia graph over the Mandelbrot boundary
aliases: [quadratic bifurcation graph]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.BoundaryJuliaGraph.nonempty}
lean:
  type: TopologyByExample.BoundaryJuliaGraph
  module: TopologyByExample.Spaces.Mandelbrot.GraphSpaces
forms:
  subject: the Julia graph over the Mandelbrot boundary
---
## Definition

Let $f_c(z)=z^2+c$ and $K_c=\{z\in\mathbb C:(f_c^n(z))_{n\ge0}\text{ is bounded}\}$.
Write $J_c=\partial K_c$ and $B=\partial\{c:0\in K_c\}$ for the
[Mandelbrot boundary](../mandelbrot-boundary/index.md).
The **Julia graph over the Mandelbrot boundary** is the subspace
$$
\mathcal J_B=\{(c,z)\in\mathbb C^2:c\in B,\ z\in J_c\}.
$$

## Description

This is a [connected](connected.md) [Polish](polish.md) space,
contained in the [compact filled graph over $B$](../boundary-filled-quadratic-julia-graph/compact.md).
No point has a
[compact neighbourhood](results/no-compact.md), even after restricting
the parameter to $B$. The parameter boundary is a
[retract](results/retract.md). Over each parameter a dense set of
Julia points supports [arbitrarily small loops](results/loops.md)
which remain distinct after abelianisation in $\mathcal J_B$.
Every nonempty open subset [fails semilocal simple connectivity](results/open.md).
Even with paths restricted to boundary parameters, a single path
component [meets every fibre densely](results/fibre-density.md).
