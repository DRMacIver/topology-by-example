---
name: 'Cofinite wedge of Knaster–Kuratowski fans with $2^{\mathfrak c}$ arms'
aliases: []
family: fan-wedges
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
  subject: 'the cofinite wedge of Knaster–Kuratowski fans with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/fan-wedges/index.md) of copies of
the Knaster–Kuratowski fan
indexed by $\mathcal P(\mathbb R)$, allowing finite exceptions at the common point.
