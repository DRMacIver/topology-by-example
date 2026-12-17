---
name: 'Cocountable Bernstein wedge with $2^{\mathfrak c}$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, bernstein, cocountable, power]
order: 11
witness: {I: 'Set ℝ', b: 'true', c: 'true'}
witness_proofs:
  bernstein: 'rfl'
  cocountable: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the cocountable Bernstein wedge with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
Bernstein’s connected set
indexed by $\mathcal P(\mathbb R)$, allowing countable exceptions at the common point.
