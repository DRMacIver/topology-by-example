---
name: 'Cocountable rational bouquet with more than $2^{\mathfrak c}$ lines'
aliases: []
family: rational-bouquets
hypothesis: [uncountable, cocountable, large]
order: 6
witness: {I: 'Set (Set ℝ)', c: 'true'}
witness_proofs:
  cocountable: 'rfl'
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the cocountable rational bouquet with more than $2^{\mathfrak c}$ lines'
---
## Definition

Take the [rational bouquet](../../families/rational-bouquets/index.md)
indexed by $\mathcal P(\mathcal P(\mathbb R))$, allowing countable exceptions at the added point.
