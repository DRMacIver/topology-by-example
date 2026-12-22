---
name: 'Cocountable rational bouquet with $2^{\mathfrak c}$ lines'
aliases: []
family: rational-bouquets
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
  subject: 'the cocountable rational bouquet with $2^{\mathfrak c}$ lines'
---
## Definition

Take the [rational bouquet](../../families/rational-bouquets/index.md)
indexed by $\mathcal P(\mathbb R)$, allowing countable exceptions at the added point.
