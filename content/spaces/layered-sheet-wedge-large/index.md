---
name: 'Layered sheet wedge with more than $2^{\mathfrak c}$ arms'
aliases: []
family: layered-sheet-wedges
hypothesis: [uncountable, large]
order: 3
witness: {I: 'Set (Set ℝ)'}
witness_proofs:
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the layered sheet wedge with more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/layered-sheet-wedges/index.md) of copies of
the union of rationally tilted sheets
with each layer indexed by $\mathcal P(\mathcal P(\mathbb R))$.
