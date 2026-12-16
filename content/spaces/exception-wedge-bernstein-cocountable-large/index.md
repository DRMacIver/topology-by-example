---
name: 'Cocountable Bernstein wedge with more than $2^{\mathfrak c}$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, bernstein, cocountable, large]
order: 12
witness: {I: 'Set (Set ℝ)', b: 'true', c: 'true'}
witness_proofs:
  bernstein: 'rfl'
  cocountable: 'rfl'
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the cocountable Bernstein wedge with more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
Bernstein’s connected set
indexed by $\mathcal P(\mathcal P(\mathbb R))$, allowing countable exceptions at the common point.
