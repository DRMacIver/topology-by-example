---
name: 'Cocountable sequence wedge with $2^{\mathfrak c}$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, sequences, cocountable, power]
order: 5
witness: {I: 'Set ℝ', b: 'false', c: 'true'}
witness_proofs:
  sequences: 'rfl'
  cocountable: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the cocountable sequence wedge with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
the space of finitely supported real sequences
indexed by $\mathcal P(\mathbb R)$, allowing countable exceptions at the common point.
