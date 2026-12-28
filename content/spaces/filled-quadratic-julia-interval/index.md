---
name: 'Filled quadratic Julia set at the interval parameter'
aliases: ['Chebyshev filled Julia set']
construction: base
family: filled-quadratic-julia-sets
order: 2
hypothesis: [interval]
hypothesis_phrase: '$c=-2$'
witness: {c: '(-2 : ℂ)'}
witness_proofs:
  interval: 'by rfl'
example: '$c=-2$'
example_name: 'the Chebyshev filled Julia set'
lean:
  module: TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterExamples
---
## Definition

For $f_c(z)=z^2+c$ let $K_c$ be the set of points of bounded forward orbit and
put $J_c=\partial K_c$. Give $K_c$ the plane subspace topology.
Here $c=-2$, so $f_c(z)=z^2-2$.

## Description

The space is [the interval $[-2,2]$](../../families/filled-quadratic-julia-sets/results/interval.md).
Among the connected members of the family this is the only parameter giving a
[real line embedding](../../families/filled-quadratic-julia-sets/results/real-embedding.md).
