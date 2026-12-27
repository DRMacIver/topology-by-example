---
name: 'Boundary of a disconnected marked Mandelbrot set with interior'
construction: base
family: marked-mandelbrot-boundaries
order: 1
hypothesis: [noncritical, has-interior]
hypothesis_phrase: '$z\ne0$ and $M_z$ has nonempty interior'
witness: {z: '(1 : ℂ)'}
witness_proofs:
  noncritical: 'by norm_num'
  has-interior: 'TopologyByExample.nonempty_interior_markedMandelbrotSet_one'
example: '$z=1$'
example_name: 'the marked boundary for $z=1$'
lean:
  module: TopologyByExample.Spaces.MarkedMandelbrotSets
---
## Definition

Give the boundary of $M_z=\{c:\sup_n|f_c^n(z)|<\infty\}$, where $f_c(w)=w^2+c$,
its plane subspace topology. Assume $z\ne0$ and $M_z$ contains an open disc.

## Description

Take $z=1$ as in the [example with interior](../marked-mandelbrot-mixed/index.md).
The frontier has a nontrivial connected component and also an [open Cantor
family of singleton components](../../families/marked-mandelbrot-sets/results/components.md), by [the component correspondence](../../families/marked-mandelbrot-boundaries/results/components.md).
