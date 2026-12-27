---
name: Graph of the filled quadratic Julia sets
aliases: [filled quadratic Julia graph]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.QuadraticFilledJuliaGraph.nonempty}
lean:
  type: TopologyByExample.QuadraticFilledJuliaGraph
  module: TopologyByExample.Spaces.QuadraticGraphs
forms:
  subject: the graph of the filled quadratic Julia sets
---
## Definition

Write $f_c(z)=z^2+c$ and let $K_c$ be the [filled Julia set](../../families/filled-quadratic-julia-sets/index.md).
The **graph of the filled quadratic Julia sets** is the subspace
$$
\mathcal K=\{(c,z)\in\mathbb C^2:(f_c^n(z))_{n\ge0}\text{ is bounded}\}.
$$

## Description

Both coordinate projections are [proper](results/parameter.md),
including the [projection onto starting points](results/starting-point.md).
The graph is [closed](locally-compact.md) and [connected](connected.md).
Its [interior](results/interior.md) consists of the interiors of the
fibres above interior parameters of the Mandelbrot set. Its
[boundary](../quadratic-julia-graph-closure/index.md) is the closure of
the Julia graph. Its [complement](../quadratic-escape-pairs/index.md)
is a connected open four-manifold.
One [path component](results/dense-component.md) has nowhere dense complement.
A continuous choice of starting point on any parameter circle $|c|=R$ with $R>2$
[escapes somewhere](results/escape-circle.md).
