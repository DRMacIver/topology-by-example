---
name: 'Layered sheet wedge with $2^{\mathfrak c}$ arms'
aliases: []
family: layered-sheet-wedges
hypothesis: [uncountable, power]
order: 2
witness: {I: 'Set ℝ'}
witness_proofs:
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the layered sheet wedge with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/layered-sheet-wedges/index.md) of copies of
the union of rationally tilted sheets
with each layer indexed by $\mathcal P(\mathbb R)$.
