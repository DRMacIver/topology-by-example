---
name: Separable additive transversal graphs of odd characteristic with a translate
family: additive-transversal-graphs
hypothesis: [positive-characteristic, two-nonzero, translated, finite-index, second-countable-target, metrizable-target]
hypothesis_phrase: '$F$ has odd characteristic, $D$ is finite, $U$ is metrizable with a countable base and a translate is added'
order: 1
witness:
  F: TopologyByExample.SharpGraphs.F₃
  D: Unit
  U: PUnit.{1}
  r: 'true'
witness_proofs:
  positive-characteristic: 'TopologyByExample.SharpGraphs.F₃.exists_natCast_eq_zero'
  two-nonzero: 'TopologyByExample.SharpGraphs.F₃.two_ne_zero'
  translated: 'rfl'
  second-countable-target: 'Finite.toSecondCountableTopology'
example: 'the field with three elements with $D=\{0\}$ and $U=\{0\}$'
example_name: 'the separable additive transversal graph over the field with three elements with a translate'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a separable additive transversal graph of odd characteristic with a translate
---
## Definition

Take an [additive transversal graph](../../families/additive-transversal-graphs/index.md) over a countable field $F$ of odd positive characteristic and add the translate.
Let $D$ be finite, and let $U$ be a space that is metrizable with a countable base.

For example, let $F$ be the field with three elements, let $D$ have one element and let $U=\{0\}$.

## Description

The space is [uniquely homogeneous](../../families/additive-transversal-graphs/values/uniquely-homogeneous.md) and [not compact](../../families/additive-transversal-graphs/values/not-compact.md). It is [metrizable](../../families/additive-transversal-graphs/values/metrizable.md) and [separable](../../families/additive-transversal-graphs/values/separable.md).
Its homeomorphism group [is a torsion group](../../families/additive-transversal-graphs/values/torsion-homeomorphism-group.md) and is [not abelian](../../families/additive-transversal-graphs/values/not-abelian-homeomorphism-group.md). With the compact-open topology it is [a topological group](../../families/additive-transversal-graphs/values/compact-open-homeo-group.md).
