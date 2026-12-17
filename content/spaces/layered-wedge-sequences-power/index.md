---
name: 'Layered sequence wedge with $2^{\mathfrak c}$ arms'
aliases: []
family: layered-wedges
hypothesis: [uncountable, sequences, power]
order: 2
witness: {I: 'Set ℝ', b: 'false'}
witness_proofs:
  sequences: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the layered sequence wedge with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/layered-wedges/index.md) of copies of
the space of finitely supported real sequences
with each layer indexed by $\mathcal P(\mathbb R)$.
