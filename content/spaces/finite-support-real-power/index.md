---
name: 'Finite-support real power with index set of cardinality $2^{\mathfrak c}$'
aliases: []
family: finite-support-real-powers
hypothesis: [uncountable, power]
order: 2
witness: {I: 'Set ℝ'}
witness_proofs:
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteRealGeometry
forms:
  subject: 'the finite-support real power with index set of cardinality $2^{\mathfrak c}$'
---
## Definition

Take the [finite-support real power](../../families/finite-support-real-powers/index.md)
on an index set of cardinality $2^{\mathfrak c}$, for example $\mathcal P(\mathbb R)$.
