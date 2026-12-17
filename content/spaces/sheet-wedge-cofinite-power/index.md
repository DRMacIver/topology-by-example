---
name: 'Cofinite wedge of rationally tilted sheets with $2^{\mathfrak c}$ arms'
aliases: []
family: sheet-wedges
hypothesis: [uncountable, cofinite, power]
order: 2
witness: {I: 'Set ℝ', c: 'false'}
witness_proofs:
  cofinite: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the cofinite wedge of rationally tilted sheets with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/sheet-wedges/index.md) of copies of
the union of rationally tilted sheets
indexed by $\mathcal P(\mathbb R)$, allowing finite exceptions at the common point.
