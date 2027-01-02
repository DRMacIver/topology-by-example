---
name: Nonseparable quadratic transversal graphs of characteristic two with infinite rows
family: quadratic-transversal-graphs
hypothesis: [characteristic-two, infinite-index, infinite-rows, unreflected]
hypothesis_phrase: '$F$ has characteristic $2$, $D$ is infinite, $L$ is infinite and $J$ is empty'
order: 12
witness:
  F: TopologyByExample.SharpGraphs.F₂
  D: ℕ
  L: ℕ
  J: Empty
witness_proofs:
  characteristic-two: 'TopologyByExample.SharpGraphs.F₂.two_eq_zero'
example: 'the field with two elements with $D=\mathbb N$, $L=\mathbb N$ and $J=\varnothing$'
example_name: 'the nonseparable quadratic transversal graph over the field with two elements with infinite rows'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a nonseparable quadratic transversal graph of characteristic two with infinite rows
---
## Definition

Take a [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over a countable field $F$ of characteristic two.
Let $D$ be countably infinite, let $L$ be countably infinite, and let $J$ be empty.
So there is no reflected coordinate.

For example, let $F$ be the field with two elements, let $D=\mathbb N$, let $L=\mathbb N$ and let $J$ be empty.

## Description

The space is [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) and [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), and it is [not separable](../../families/quadratic-transversal-graphs/values/not-separable.md).
Its homeomorphism group is [abelian](../../families/quadratic-transversal-graphs/values/abelian-homeomorphism-group.md) and [is a torsion group](../../families/quadratic-transversal-graphs/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [not a topological group](../../families/quadratic-transversal-graphs/values/not-compact-open-homeo-group.md).
Any two points can be [exchanged by a homeomorphism](../../families/quadratic-transversal-graphs/values/bihomogeneous.md), yet the space [carries no group structure](../../families/quadratic-transversal-graphs/values/not-admits-topological-group-structure.md) that makes it a topological group.
