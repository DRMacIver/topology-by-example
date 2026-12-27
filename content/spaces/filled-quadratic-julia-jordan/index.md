---
name: 'Filled quadratic Julia set homeomorphic to a closed disc'
aliases: ['cauliflower filled Julia set', 'parabolic filled Julia set at the cusp']
construction: base
family: filled-quadratic-julia-sets
order: 4
hypothesis: [locally-connected, one-component]
hypothesis_phrase: '$J_c$ is locally connected and $\operatorname{int}K_c$ is nonempty and connected'
witness: {c: '(1 / 4 : ℂ)'}
witness_proofs:
  locally-connected: 'TopologyByExample.locallyConnectedSpace_juliaSet_quarter'
  one-component: 'TopologyByExample.isConnected_interior_filledJuliaSet_quarter'
example: '$c=1/4$'
example_name: 'the cauliflower filled Julia set'
lean:
  module: TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterExamples
---
## Definition

For $f_c(z)=z^2+c$ let $K_c$ be the set of points of bounded forward orbit and
put $J_c=\partial K_c$. Give $K_c$ the plane subspace topology.
Assume $J_c$ is locally connected and the interior of $K_c$ is nonempty and
connected. The [quarter-disc theorem](../../families/quadratic-julia-sets/results/quarter-disc.md) and
[circle criterion](../../families/quadratic-julia-sets/results/circle.md) supply the example $c=1/4$.

## Description

The two spaces form a [circle and a closed disc](../../families/filled-quadratic-julia-sets/results/simultaneous.md)
under one homeomorphism of the plane.
