---
name: 'Locally connected filled quadratic Julia set with disconnected interior'
aliases: ['basilica filled Julia set']
construction: base
family: filled-quadratic-julia-sets
order: 5
hypothesis: [locally-connected, many-components]
hypothesis_phrase: '$J_c$ is locally connected and $\operatorname{int}K_c$ is disconnected'
witness: {c: '(-1 : ℂ)'}
witness_proofs:
  locally-connected: 'TopologyByExample.locallyConnectedSpace_juliaSet_neg_one'
  many-components: 'TopologyByExample.not_isPreconnected_interior_filledJuliaSet_neg_one'
example: '$c=-1$'
example_name: 'the basilica filled Julia set'
lean:
  module: TopologyByExample.Theorems.ComplexDynamics.QuadraticParameterExamples
---
## Definition

For $f_c(z)=z^2+c$ let $K_c$ be the set of points of bounded forward orbit and
put $J_c=\partial K_c$. Give $K_c$ the plane subspace topology.
Assume $J_c$ is locally connected and the interior of $K_c$ is disconnected.
The basilica parameter $c=-1$ has a critical two-cycle $0,-1$.
It belongs to the [period-two component](../mandelbrot-interior/results/period-two.md).
The cycle is superattracting, so
[local connectedness follows](../../families/quadratic-julia-sets/results/attracting-landing.md).
If the interior were connected, the [normal family argument](../../families/quadratic-julia-sets/results/attracting.md)
would force the two distinct cycle points $0,-1$ to coincide.

## Description

There are [infinitely many interior components](../../families/filled-quadratic-julia-sets/results/components.md).
The filled set is [contractible](../../families/filled-quadratic-julia-sets/values/contractible.md), and the
boundary has [uncountable rational first homology](../../families/quadratic-julia-sets/results/groups.md).
