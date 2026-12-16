---
name: 'Layered Bernstein wedge with $2^{\mathfrak c}$ arms'
aliases: []
family: layered-wedges
hypothesis: [uncountable, bernstein, power]
order: 5
witness: {I: 'Set ℝ', b: 'true'}
witness_proofs:
  bernstein: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the layered Bernstein wedge with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/layered-wedges/index.md) of copies of
Bernstein’s connected set
with each layer indexed by $\mathcal P(\mathbb R)$.
