---
name: Separable quadratic transversal graphs of odd characteristic with finite rows
family: quadratic-transversal-graphs
hypothesis: [positive-characteristic, two-nonzero, finite-index, finite-rows, unreflected]
hypothesis_phrase: '$F$ has odd characteristic, $D$ is finite, $L$ is finite and $J$ is empty'
order: 5
witness:
  F: TopologyByExample.SharpGraphs.F₃
  D: Unit
  L: Unit
  J: Empty
witness_proofs:
  positive-characteristic: 'TopologyByExample.SharpGraphs.F₃.exists_natCast_eq_zero'
  two-nonzero: 'TopologyByExample.SharpGraphs.F₃.two_ne_zero'
example: 'the field with three elements with $D=\{0\}$, $L=\{0\}$ and $J=\varnothing$'
example_name: 'the separable quadratic transversal graph over the field with three elements with finite rows'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a separable quadratic transversal graph of odd characteristic with finite rows
---
## Definition

Take a [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over a countable field $F$ of odd positive characteristic.
Let $D$ be finite, let $L$ be finite and nonempty, and let $J$ be empty.
So there is no reflected coordinate.

For example, let $F$ be the field with three elements, let $D$ have one element, let $L$ have one element and let $J$ be empty.

## Description

The space is [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) and [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), and it is [separable](../../families/quadratic-transversal-graphs/values/separable.md).
Its homeomorphism group is [abelian](../../families/quadratic-transversal-graphs/values/abelian-homeomorphism-group.md) and [is a torsion group](../../families/quadratic-transversal-graphs/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [a topological group](../../families/quadratic-transversal-graphs/values/compact-open-homeo-group.md).
The space is [not bihomogeneous](../../families/quadratic-transversal-graphs/values/not-bihomogeneous.md), so there are two points that no homeomorphism exchanges.
