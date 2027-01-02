---
name: Separable quadratic transversal graphs of characteristic two with finite rows
family: quadratic-transversal-graphs
hypothesis: [characteristic-two, finite-index, finite-rows, unreflected]
hypothesis_phrase: '$F$ has characteristic $2$, $D$ is finite, $L$ is finite and $J$ is empty'
order: 9
witness:
  F: TopologyByExample.SharpGraphs.F₂
  D: Unit
  L: Unit
  J: Empty
witness_proofs:
  characteristic-two: 'TopologyByExample.SharpGraphs.F₂.two_eq_zero'
example: 'the field with two elements with $D=\{0\}$, $L=\{0\}$ and $J=\varnothing$'
example_name: 'the separable quadratic transversal graph over the field with two elements with finite rows'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a separable quadratic transversal graph of characteristic two with finite rows
---
## Definition

Take a [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over a countable field $F$ of characteristic two.
Let $D$ be finite, let $L$ be finite and nonempty, and let $J$ be empty.
So there is no reflected coordinate.

For example, let $F$ be the field with two elements, let $D$ have one element, let $L$ have one element and let $J$ be empty.

## Description

The space is [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) and [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), and it is [separable](../../families/quadratic-transversal-graphs/values/separable.md).
Its homeomorphism group is [abelian](../../families/quadratic-transversal-graphs/values/abelian-homeomorphism-group.md) and [is a torsion group](../../families/quadratic-transversal-graphs/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [a topological group](../../families/quadratic-transversal-graphs/values/compact-open-homeo-group.md).
Any two points can be [exchanged by a homeomorphism](../../families/quadratic-transversal-graphs/values/bihomogeneous.md), yet the space [carries no group structure](../../families/quadratic-transversal-graphs/values/not-admits-topological-group-structure.md) that makes it a topological group.
