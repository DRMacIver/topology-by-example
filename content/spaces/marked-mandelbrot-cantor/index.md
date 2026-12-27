---
name: 'Marked Mandelbrot set for a large mark'
construction: base
family: marked-mandelbrot-sets
order: 2
hypothesis: [large]
hypothesis_phrase: '$|z|\ge 2$'
witness: {z: '(2 : ℂ)'}
witness_proofs:
  large: 'by norm_num'
example: '$z=2$'
example_name: 'the marked parameter set for $z=2$'
lean:
  module: TopologyByExample.Spaces.MarkedMandelbrotSets
---
## Definition

Fix $z$ of modulus at least two. Give the set $M_z$ of parameters for which
$z$ has bounded orbit under $w\mapsto w^2+c$ the subspace topology of the plane.

## Description

Every such parameter set is [a Cantor space](../../families/marked-mandelbrot-sets/results/large.md).
At the threshold $z=2$, its intersection with the ordinary Mandelbrot set
consists of $-2$. Indeed $2$ is fixed at $c=-2$, and no other parameter
in $M$ keeps its orbit bounded.
