---
name: Nonseparable quadratic transversal graphs of characteristic zero with infinite rows and a reflected coordinate
family: quadratic-transversal-graphs
hypothesis: [characteristic-zero, infinite-index, infinite-rows, reflected]
hypothesis_phrase: '$F$ has characteristic $0$, $D$ is infinite, $L$ is infinite and $J$ is nonempty'
order: 14
witness:
  F: TopologyByExample.SharpGraphs.FQ
  D: ℕ
  L: ℕ
  J: Unit
example: '$\mathbb Q$ with $D=\mathbb N$, $L=\mathbb N$ and $J=\{0\}$'
example_name: 'the nonseparable quadratic transversal graph over $\mathbb Q$ with infinite rows and a reflected coordinate'
construction: base
conditions:
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a nonseparable quadratic transversal graph of characteristic zero with infinite rows and a reflected coordinate
---
## Definition

Take a [quadratic transversal graph](../../families/quadratic-transversal-graphs/index.md) over a countable field $F$ of characteristic zero.
Let $D$ be countably infinite, let $L$ be countably infinite, and let $J$ be nonempty.
So at least one coordinate is reflected.

For example, let $F=\mathbb Q$, let $D=\mathbb N$, let $L=\mathbb N$ and let $J$ have one element.

## Description

The space is [uniquely homogeneous](../../families/quadratic-transversal-graphs/values/uniquely-homogeneous.md) and [metrizable](../../families/quadratic-transversal-graphs/values/metrizable.md), and it is [not separable](../../families/quadratic-transversal-graphs/values/not-separable.md).
Its homeomorphism group is [not abelian](../../families/quadratic-transversal-graphs/values/not-abelian-homeomorphism-group.md) and [contains elements of infinite order](../../families/quadratic-transversal-graphs/values/not-torsion-homeomorphism-group.md).
With the compact-open topology this group is [not a topological group](../../families/quadratic-transversal-graphs/values/not-compact-open-homeo-group.md).
