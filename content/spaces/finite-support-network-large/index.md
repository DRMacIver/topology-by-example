---
name: 'Finite-support network power with index set of cardinality greater than $2^{\mathfrak c}$'
aliases: []
family: finite-support-network-powers
hypothesis: [uncountable, large]
order: 3
witness: {I: 'Set (Set ℝ)'}
witness_proofs:
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the finite-support network power with index set of cardinality greater than $2^{\mathfrak c}$'
---
## Definition

Take the [finite-support network power](../../families/finite-support-network-powers/index.md)
on an index set of cardinality greater than $2^{\mathfrak c}$, for example $\mathcal P(\mathcal P(\mathbb R))$.
