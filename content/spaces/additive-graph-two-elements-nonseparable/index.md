---
name: Nonseparable metrizable additive transversal graphs over the field with two elements
family: additive-transversal-graphs
hypothesis: [two-elements, untranslated, infinite-index, metrizable-target]
hypothesis_phrase: '$F$ has two elements, $D$ is infinite, $U$ is metrizable and no translate is added'
order: 5
witness:
  F: TopologyByExample.SharpGraphs.F₂
  D: ℕ
  U: PUnit.{1}
  r: 'false'
witness_proofs:
  two-elements: 'TopologyByExample.SharpGraphs.F₂.eq_one'
  untranslated: 'rfl'
example: 'the field with two elements with $D=\mathbb N$ and $U=\{0\}$'
example_name: 'the nonseparable metrizable additive transversal graph over the field with two elements'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a nonseparable metrizable additive transversal graph over the field with two elements
---
## Definition

Take an [additive transversal graph](../../families/additive-transversal-graphs/index.md) over the field $F$ with two elements and do not add the translate.
Let $D$ be countably infinite, and let $U$ be a space that is metrizable.

For example, let $F$ be the field with two elements, let $D=\mathbb N$ and let $U=\{0\}$.

## Description

The space is [uniquely homogeneous](../../families/additive-transversal-graphs/values/uniquely-homogeneous.md) and [not compact](../../families/additive-transversal-graphs/values/not-compact.md). It is [metrizable](../../families/additive-transversal-graphs/values/metrizable.md) and [not separable](../../families/additive-transversal-graphs/values/not-separable.md).
It carries the structure of [a topological group](../../families/additive-transversal-graphs/values/admits-topological-group-structure.md), and its homeomorphisms are the [translations](../../families/additive-transversal-graphs/values/uniquely-homogeneous.md). Every homeomorphism has [finite order](../../families/additive-transversal-graphs/values/torsion-homeomorphism-group.md).
