---
name: 'Discrete targets on $[0,\omega_2]$'
aliases: ['$C_p([0,\omega_2],\mathbb Z/2\mathbb Z)$']
family: ordinal-function-groups
hypothesis: [second, discrete]
hypothesis_phrase: '$\alpha=2$ and $G$ is discrete'
order: 4
witness:
  α: '2'
  G: 'ZMod 2'
witness_proofs:
  second: rfl
example: '$\alpha=2$, with $G=\mathbb Z/2\mathbb Z$'
example_name: '$C_p([0,\omega_2],\mathbb Z/2\mathbb Z)$'
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalFunctionExamples
forms:
  subject: 'a pointwise function group on $[0,\omega_2]$ with discrete target'
---
## Definition

Take the [pointwise function group](../../families/ordinal-function-groups/index.md)
on $[0,\omega_2]$ with a nontrivial countable discrete group $G$,
for example the two-element group.

## Description

This is a [zero-dimensional](../../families/ordinal-function-groups/values/zero-dimensional.md)
[$W$-space](../../families/ordinal-function-groups/values/game.md)
of [cardinality $\aleph_2$](../../families/ordinal-function-groups/results/discrete-size.md).
It has a [point-finite $\pi$-base](../../families/ordinal-function-groups/results/pi-base.md)
but [no embedding](../../families/ordinal-function-groups/results/sigma.md)
in a $\Sigma$-product of first countable spaces.
