---
name: 'Cocountable sine network wedge with $2^{\mathfrak c}$ arms'
aliases: []
family: network-wedges
hypothesis: [uncountable, cocountable, power]
order: 5
witness: {I: 'Set ℝ', c: 'true'}
witness_proofs:
  cocountable: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the cocountable sine network wedge with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/network-wedges/index.md) of copies of
the [sine continuum network](../sine-continuum-network/index.md)
indexed by $\mathcal P(\mathbb R)$, allowing countable exceptions at the common point.
