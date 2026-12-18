---
name: 'Cocountable wedge of rationally tilted sheets with $2^{\mathfrak c}$ arms'
aliases: []
family: sheet-wedges
hypothesis: [uncountable, cocountable, power]
order: 5
witness: {I: 'Set ℝ', c: 'true'}
witness_proofs:
  cocountable: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the cocountable wedge of rationally tilted sheets with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/sheet-wedges/index.md) of copies of
the union of rationally tilted sheets
indexed by $\mathcal P(\mathbb R)$, allowing countable exceptions at the common point.
