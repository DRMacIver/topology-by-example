---
name: 'Cofinite Bernstein wedge with $2^{\mathfrak c}$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, bernstein, cofinite, power]
order: 8
witness: {I: 'Set ℝ', b: 'true', c: 'false'}
witness_proofs:
  bernstein: 'rfl'
  cofinite: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the cofinite Bernstein wedge with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
Bernstein’s connected set
indexed by $\mathcal P(\mathbb R)$, allowing finite exceptions at the common point.
