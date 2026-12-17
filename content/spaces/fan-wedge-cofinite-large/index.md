---
name: 'Cofinite wedge of Knaster–Kuratowski fans with more than $2^{\mathfrak c}$ arms'
aliases: []
family: fan-wedges
hypothesis: [uncountable, cofinite, large]
order: 3
witness: {I: 'Set (Set ℝ)', c: 'false'}
witness_proofs:
  cofinite: 'rfl'
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the cofinite wedge of Knaster–Kuratowski fans with more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/fan-wedges/index.md) of copies of
the Knaster–Kuratowski fan
indexed by $\mathcal P(\mathcal P(\mathbb R))$, allowing finite exceptions at the common point.
