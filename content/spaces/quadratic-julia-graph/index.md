---
name: Graph of the quadratic Julia sets
aliases: [quadratic Julia graph]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.QuadraticJuliaGraph.nonempty}
lean:
  type: TopologyByExample.QuadraticJuliaGraph
  module: TopologyByExample.Spaces.QuadraticGraphs
forms:
  subject: the graph of the quadratic Julia sets
---
## Definition

For $c\in\mathbb C$ write $f_c(z)=z^2+c$. Let $K_c$ be the set of $z$ for
which $(f_c^n(z))_{n\ge0}$ is bounded, and $J_c=\partial K_c$ the
[Julia set](../../families/quadratic-julia-sets/index.md). The **graph
of the quadratic Julia sets** is the subspace
$$
\mathcal J=\{(c,z)\in\mathbb C^2:z\in J_c\}
$$
of complex two-space.

## Description

Each vertical section is a Julia set. The projection to parameters is
[open](results/projection.md). The graph is [connected](connected.md)
even though every fibre outside the [Mandelbrot set](../mandelbrot-set/index.md)
is a Cantor set. It is [Polish](polish.md) and
[fails to be $\sigma$-compact](sigma-compact.md).

The local topology distinguishes three regions. Above the
Mandelbrot interior the graph has [locally connected open
neighbourhoods](results/locally-connected.md). Above the exterior
there are compact neighbourhoods but no locally connected open ones.
Above the boundary there are [no compact neighbourhoods](results/compact.md).
The [closure](../quadratic-julia-graph-closure/index.md) fills in exactly
the bounded Fatou domains over the boundary.
One [path component](results/dense-component.md) contains a dense open
subset. It includes every exterior fibre, joined by paths through the
[interval over $-2$](results/one-interval.md). It also meets each fibre
over $M$ [densely](results/fibre-density.md). Despite the abundance
of [local sections](results/sections.md), the parameter projection has
[no global section](results/no-section.md).
