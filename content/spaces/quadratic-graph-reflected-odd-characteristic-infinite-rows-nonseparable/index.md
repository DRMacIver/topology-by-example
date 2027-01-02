---
name: Nonseparable quadratic transversal graphs of odd characteristic with infinite rows and a reflected coordinate
family: quadratic-transversal-graphs
hypothesis: [positive-characteristic, two-nonzero, infinite-index, infinite-rows, reflected]
hypothesis_phrase: '$F$ has odd characteristic, $D$ is infinite, $L$ is infinite and $J$ is nonempty'
order: 16
witness:
  F: TopologyByExample.SharpGraphs.F₃
  D: ℕ
  L: ℕ
  J: Unit
witness_proofs:
  positive-characteristic: 'TopologyByExample.SharpGraphs.F₃.exists_natCast_eq_zero'
  two-nonzero: 'TopologyByExample.SharpGraphs.F₃.two_ne_zero'
example: 'the field with three elements with $D=\mathbb N$, $L=\mathbb N$ and $J=\{0\}$'
example_name: 'the nonseparable quadratic transversal graph over the field with three elements with infinite rows and a reflected coordinate'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a nonseparable quadratic transversal graph of odd characteristic with infinite rows and a reflected coordinate
---
## Definition

Take a [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over a countable field $F$ of odd positive characteristic.
Let $D$ be countably infinite, let $L$ be countably infinite, and let $J$ be nonempty.
So at least one coordinate is reflected.

For example, let $F$ be the field with three elements, let $D=\mathbb N$, let $L=\mathbb N$ and let $J$ have one element.

## Description

The space is [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) and [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), and it is [not separable](../../families/quadratic-transversal-graphs/values/not-separable.md).
Its homeomorphism group is [not abelian](../../families/quadratic-transversal-graphs/values/not-abelian-homeomorphism-group.md) but [is a torsion group](../../families/quadratic-transversal-graphs/values/torsion-homeomorphism-group.md).
With the compact-open topology this group is [not a topological group](../../families/quadratic-transversal-graphs/values/not-compact-open-homeo-group.md).
