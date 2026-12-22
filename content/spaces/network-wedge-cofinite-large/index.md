---
name: 'Cofinite sine network wedge with more than $2^{\mathfrak c}$ arms'
aliases: []
family: network-wedges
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
  subject: 'the cofinite sine network wedge with more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/network-wedges/index.md) of copies of
the [sine continuum network](../sine-continuum-network/index.md)
indexed by $\mathcal P(\mathcal P(\mathbb R))$, allowing finite exceptions at the common point.
