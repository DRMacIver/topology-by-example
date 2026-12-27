---
name: 'Filled quadratic Julia set with escaping critical orbit'
aliases: ['Cantor filled Julia set']
construction: base
family: filled-quadratic-julia-sets
order: 1
hypothesis: [escaping]
hypothesis_phrase: '$c\notin M$'
witness: {c: '(1 : ℂ)'}
witness_proofs:
  escaping: 'TopologyByExample.one_notMem_mandelbrotSet'
example: '$c=1$'
example_name: 'the filled Julia set for $c=1$'
lean:
  module: TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterExamples
---
## Definition

For $f_c(z)=z^2+c$ let $K_c$ be the set of points of bounded forward orbit and
put $J_c=\partial K_c$. Give $K_c$ the plane subspace topology.
Suppose the orbit of $0$ is unbounded. For example at $c=1$ it starts
$0,1,2,5$ and then grows without bound.

## Description

The [full shift on two symbols](../../families/filled-quadratic-julia-sets/results/shift.md) models the dynamics
on $K_c$. The [Julia set is the same Cantor set](../../families/quadratic-julia-sets/results/cantor.md).
