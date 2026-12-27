---
name: 'Discrete targets on the closed initial ordinal of size $2^{\mathfrak c}$'
aliases: ['$C_p([0,\kappa],\mathbb Z/2\mathbb Z)$ for $|\kappa|=2^{\mathfrak c}$']
family: ordinal-function-groups
hypothesis: [power, discrete]
hypothesis_phrase: '$\aleph_\alpha=2^{\mathfrak c}$ and $G$ is discrete'
order: 6
witness:
  α: 'TopologyByExample.OrdinalFunction.powerIndex'
  G: 'ZMod 2'
witness_proofs:
  power: TopologyByExample.OrdinalFunction.powerIndex_spec
example: '$\kappa$ the least ordinal of size $2^{\mathfrak c}$, with $G=\mathbb Z/2\mathbb Z$'
example_name: '$C_p([0,\kappa],\mathbb Z/2\mathbb Z)$ for $|\kappa|=2^{\mathfrak c}$'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalFunctionExamples
forms:
  subject: 'a pointwise function group of size $2^{\mathfrak c}$ with discrete target'
---
## Definition

Take the [pointwise function group](../../families/ordinal-function-groups/index.md)
on $[0,\kappa]$ for the least ordinal $\kappa$ of cardinality
$2^{\mathfrak c}$ and a nontrivial countable discrete group $G$.
One choice for $G$ is the two-element group.

## Description

The group has [cardinality](../../families/ordinal-function-groups/values/power.md)
and [weight](../../families/ordinal-function-groups/results/invariants.md)
$2^{\mathfrak c}$. It contains a
[closed discrete set of size $\mathfrak c$](../../families/ordinal-function-groups/values/large-closed-discrete.md)
despite satisfying the [countable chain condition](../../families/ordinal-function-groups/values/ccc.md).
