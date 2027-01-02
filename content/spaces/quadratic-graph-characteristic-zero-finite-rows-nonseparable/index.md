---
name: Nonseparable quadratic transversal graphs of characteristic zero with finite rows
family: quadratic-transversal-graphs
hypothesis: [characteristic-zero, infinite-index, finite-rows, unreflected]
hypothesis_phrase: '$F$ has characteristic $0$, $D$ is infinite, $L$ is finite and $J$ is empty'
order: 2
witness:
  F: TopologyByExample.SharpGraphs.FQ
  D: ℕ
  L: Unit
  J: Empty
example: '$\mathbb Q$ with $D=\mathbb N$, $L=\{0\}$ and $J=\varnothing$'
example_name: 'the nonseparable quadratic transversal graph over $\mathbb Q$ with finite rows'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a nonseparable quadratic transversal graph of characteristic zero with finite rows
---
## Definition

Take a [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over a countable field $F$ of characteristic zero.
Let $D$ be countably infinite, let $L$ be finite and nonempty, and let $J$ be empty.
So there is no reflected coordinate.

For example, let $F=\mathbb Q$, let $D=\mathbb N$, let $L$ have one element and let $J$ be empty.

## Description

The space is [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) and [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), and it is [not separable](../../families/quadratic-transversal-graphs/values/not-separable.md).
Its homeomorphism group is [abelian](../../families/quadratic-transversal-graphs/values/abelian-homeomorphism-group.md) but [contains elements of infinite order](../../families/quadratic-transversal-graphs/values/not-torsion-homeomorphism-group.md).
With the compact-open topology this group is [a topological group](../../families/quadratic-transversal-graphs/values/compact-open-homeo-group.md).
The space is [not bihomogeneous](../../families/quadratic-transversal-graphs/values/not-bihomogeneous.md), so there are two points that no homeomorphism exchanges.
