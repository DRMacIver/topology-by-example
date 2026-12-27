---
name: 'Disconnected marked Mandelbrot set with interior'
construction: base
family: marked-mandelbrot-sets
order: 1
hypothesis: [noncritical, has-interior]
hypothesis_phrase: '$z\ne0$ and $M_z$ has nonempty interior'
witness: {z: '(1 : ℂ)'}
witness_proofs:
  noncritical: 'by norm_num'
  has-interior: 'TopologyByExample.nonempty_interior_markedMandelbrotSet_one'
example: '$z=1$'
example_name: 'the marked parameter set for $z=1$'
lean:
  module: TopologyByExample.Spaces.MarkedMandelbrotSets
---
## Definition

For a nonzero $z$ take the set $M_z$ of parameters $c$ for which the orbit
of $z$ under $w\mapsto w^2+c$ is bounded. Assume $M_z$ contains an open disc.
Use the subspace topology from the complex plane.

## Description

The [unit disc criterion](../../families/marked-mandelbrot-sets/results/unit-disc.md)
includes $z=1$, even though $1$ lies on the Julia set of $w\mapsto w^2$.
Open discs and [clopen Cantor sets](../../families/marked-mandelbrot-sets/results/patches.md)
coexist in this compact space.
