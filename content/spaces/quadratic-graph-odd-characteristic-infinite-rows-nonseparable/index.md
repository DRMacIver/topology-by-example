---
name: Nonseparable quadratic transversal graphs of odd characteristic with infinite rows
family: quadratic-transversal-graphs
hypothesis: [positive-characteristic, two-nonzero, infinite-index, infinite-rows, unreflected]
hypothesis_phrase: '$F$ has odd characteristic, $D$ is infinite, $L$ is infinite and $J$ is empty'
order: 8
witness:
  F: TopologyByExample.SharpGraphs.F₃
  D: ℕ
  L: ℕ
  J: Empty
witness_proofs:
  positive-characteristic: 'TopologyByExample.SharpGraphs.F₃.exists_natCast_eq_zero'
  two-nonzero: 'TopologyByExample.SharpGraphs.F₃.two_ne_zero'
example: 'the field with three elements with $D=\mathbb N$, $L=\mathbb N$ and $J=\varnothing$'
example_name: 'the nonseparable quadratic transversal graph over the field with three elements with infinite rows'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a nonseparable quadratic transversal graph of odd characteristic with infinite rows
---
## Definition

Take a [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over a countable field $F$ of odd positive characteristic.
Let $D$ be countably infinite, let $L$ be countably infinite, and let $J$ be empty.
So there is no reflected coordinate.

For example, let $F$ be the field with three elements, let $D=\mathbb N$, let $L=\mathbb N$ and let $J$ be empty.

## Description

The space is [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) and [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), and it is [not separable](../../families/quadratic-transversal-graphs/values/not-separable.md).
Its homeomorphism group is [abelian](../../families/quadratic-transversal-graphs/values/abelian-homeomorphism-group.md) and [is a torsion group](../../families/quadratic-transversal-graphs/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [not a topological group](../../families/quadratic-transversal-graphs/values/not-compact-open-homeo-group.md).
The space is [not bihomogeneous](../../families/quadratic-transversal-graphs/values/not-bihomogeneous.md), so there are two points that no homeomorphism exchanges.
