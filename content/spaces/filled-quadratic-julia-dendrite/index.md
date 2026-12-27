---
name: 'Filled quadratic Julia set that is a dendrite other than an arc'
aliases: ['Misiurewicz filled Julia set at $i$']
construction: base
family: filled-quadratic-julia-sets
order: 3
hypothesis: [locally-connected, empty-interior, noninterval]
hypothesis_phrase: '$J_c$ is locally connected, $K_c$ has empty interior and $c\ne-2$'
witness: {c: 'Complex.I'}
witness_proofs:
  locally-connected: 'TopologyByExample.locallyConnectedSpace_juliaSet_I'
  empty-interior: 'TopologyByExample.interior_filledJuliaSet_I'
  noninterval: 'by change Complex.I ≠ (-2 : ℂ); intro h; have e := congrArg Complex.im h; norm_num at e'
example: '$c=i$'
example_name: 'the filled Julia set for $c=i$'
lean:
  module: TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterExamples
---
## Definition

For $f_c(z)=z^2+c$ let $K_c$ be the set of points of bounded forward orbit and
put $J_c=\partial K_c$. Give $K_c$ the plane subspace topology.
Assume $J_c$ is locally connected, $K_c$ has empty interior and $c\ne-2$.
For $c=i$ the orbit $0,i,-1+i,-i,-1+i,\ldots$ is strictly preperiodic.
The [strict preperiodicity theorem](../../families/quadratic-julia-sets/results/strict.md) applies.

## Description

Both sets are [the same dendrite](../../families/quadratic-julia-sets/results/dendrite.md).
The [real embedding criterion](../../families/filled-quadratic-julia-sets/results/real-embedding.md) excludes an arc.
