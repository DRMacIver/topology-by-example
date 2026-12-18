---
name: 'Cocountable sequence wedge with more than $2^{\mathfrak c}$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, sequences, cocountable, large]
order: 6
witness: {I: 'Set (Set ℝ)', b: 'false', c: 'true'}
witness_proofs:
  sequences: 'rfl'
  cocountable: 'rfl'
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the cocountable sequence wedge with more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
the space of finitely supported real sequences
indexed by $\mathcal P(\mathcal P(\mathbb R))$, allowing countable exceptions at the common point.
