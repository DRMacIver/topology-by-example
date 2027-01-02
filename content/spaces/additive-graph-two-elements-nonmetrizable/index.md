---
name: Nonmetrizable additive transversal graphs over the field with two elements
family: additive-transversal-graphs
hypothesis: [two-elements, untranslated, infinite-index, nonmetrizable-target]
hypothesis_phrase: '$F$ has two elements, $D$ is infinite, $U$ is not metrizable and no translate is added'
order: 6
witness:
  F: TopologyByExample.SharpGraphs.F₂
  D: ℕ
  U: TopologyByExample.SharpGraphs.fineTarget TopologyByExample.SharpGraphs.F₂
  r: 'false'
witness_proofs:
  two-elements: 'TopologyByExample.SharpGraphs.F₂.eq_one'
  untranslated: 'rfl'
  nonmetrizable-target: 'TopologyByExample.SharpGraphs.not_metrizableSpace_fineTarget TopologyByExample.SharpGraphs.F₂'
example: 'the field with two elements with $D=\mathbb N$ and the finitely supported families on $\mathbb R$ as $U$'
example_name: 'the nonmetrizable additive transversal graph over the field with two elements'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a nonmetrizable additive transversal graph over the field with two elements
---
## Definition

Take an [additive transversal graph](../../families/additive-transversal-graphs/index.md) over the field $F$ with two elements and do not add the translate.
Let $D$ be countably infinite, and let $U$ be a space that is not metrizable.

For example, let $F$ be the field with two elements, let $D=\mathbb N$ and define $U$ as follows.
Let $U$ be the vector space of all families $(u_d)_{d\in\mathbb R}$ in $W$ with only finitely many nonzero entries, with the topology of pointwise
convergence. It has at most $\mathfrak c$ elements, since a family is given by a finite subset of $\mathbb R\times W$. The maps $t\mapsto(\chi_tu_d)_d$ are paths from $0$ to $(u_d)_d$, so $U$ is path connected. It is not
metrizable. Indeed, countably many neighbourhoods of $0$ contain basic ones that restrict only countably many entries. Let $d$ be an index not among them. The
family with the entry $\chi_1$ at $d$ and zeros elsewhere belongs to all these neighbourhoods, but not to $\{u:\|u_d\|<1\}$. So $0$ has no countable neighbourhood base.

## Description

The space is [uniquely homogeneous](../../families/additive-transversal-graphs/values/uniquely-homogeneous.md) and [not compact](../../families/additive-transversal-graphs/values/not-compact.md). It is [not metrizable](../../families/additive-transversal-graphs/values/not-metrizable.md) and [not separable](../../families/additive-transversal-graphs/values/not-separable.md).
It carries the structure of [a topological group](../../families/additive-transversal-graphs/values/admits-topological-group-structure.md), and its homeomorphisms are the [translations](../../families/additive-transversal-graphs/values/uniquely-homogeneous.md). Every homeomorphism has [finite order](../../families/additive-transversal-graphs/values/torsion-homeomorphism-group.md).
