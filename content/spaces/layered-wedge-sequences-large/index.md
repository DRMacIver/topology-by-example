---
name: 'Layered sequence wedge with more than $2^{\mathfrak c}$ arms'
aliases: []
family: layered-wedges
hypothesis: [uncountable, sequences, large]
order: 3
witness: {I: 'Set (Set ℝ)', b: 'false'}
witness_proofs:
  sequences: 'rfl'
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the layered sequence wedge with more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/layered-wedges/index.md) of copies of
the space of finitely supported real sequences
with each layer indexed by $\mathcal P(\mathcal P(\mathbb R))$.
