---
name: Nonmetrizable additive transversal graphs of odd characteristic with a translate
family: additive-transversal-graphs
hypothesis: [positive-characteristic, two-nonzero, translated, infinite-index, nonmetrizable-target]
hypothesis_phrase: '$F$ has odd characteristic, $D$ is infinite, $U$ is not metrizable and a translate is added'
order: 4
witness:
  F: TopologyByExample.SharpGraphs.F₃
  D: ℕ
  U: TopologyByExample.SharpGraphs.fineTarget TopologyByExample.SharpGraphs.F₃
  r: 'true'
witness_proofs:
  positive-characteristic: 'TopologyByExample.SharpGraphs.F₃.exists_natCast_eq_zero'
  two-nonzero: 'TopologyByExample.SharpGraphs.F₃.two_ne_zero'
  translated: 'rfl'
  nonmetrizable-target: 'TopologyByExample.SharpGraphs.not_metrizableSpace_fineTarget TopologyByExample.SharpGraphs.F₃'
example: 'the field with three elements with $D=\mathbb N$ and the finitely supported families on $\mathbb R$ as $U$'
example_name: 'the nonmetrizable additive transversal graph over the field with three elements with a translate'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
forms:
  subject: a nonmetrizable additive transversal graph of odd characteristic with a translate
---
## Definition

Take an [additive transversal graph](../../families/additive-transversal-graphs/index.md) over a countable field $F$ of odd positive characteristic and add the translate.
Let $D$ be countably infinite, and let $U$ be a space that is not metrizable.

For example, let $F$ be the field with three elements, let $D=\mathbb N$ and define $U$ as follows.
Let $U$ be the vector space of all families $(u_d)_{d\in\mathbb R}$ in $W$ with only finitely many nonzero entries, with the topology of pointwise
convergence. It has at most $\mathfrak c$ elements, since a family is given by a finite subset of $\mathbb R\times W$. The maps $t\mapsto(\chi_tu_d)_d$ are paths from $0$ to $(u_d)_d$, so $U$ is path connected. It is not
metrizable. Indeed, countably many neighbourhoods of $0$ contain basic ones that restrict only countably many entries. Let $d$ be an index not among them. The
family with the entry $\chi_1$ at $d$ and zeros elsewhere belongs to all these neighbourhoods, but not to $\{u:\|u_d\|<1\}$. So $0$ has no countable neighbourhood base.

## Description

The space is [uniquely homogeneous](../../families/additive-transversal-graphs/values/uniquely-homogeneous.md) and [not compact](../../families/additive-transversal-graphs/values/not-compact.md). It is [not metrizable](../../families/additive-transversal-graphs/values/not-metrizable.md) and [not separable](../../families/additive-transversal-graphs/values/not-separable.md).
Its homeomorphism group [is a torsion group](../../families/additive-transversal-graphs/values/torsion-homeomorphism-group.md) and is [not abelian](../../families/additive-transversal-graphs/values/not-abelian-homeomorphism-group.md). With the compact-open topology it is [a topological group](../../families/additive-transversal-graphs/values/compact-open-homeo-group.md).
