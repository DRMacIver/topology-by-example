---
name: 'Cofinite rational bouquet with $2^{\mathfrak c}$ lines'
aliases: []
family: rational-bouquets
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
  subject: 'the cofinite rational bouquet with $2^{\mathfrak c}$ lines'
---
## Definition

Take the [rational bouquet](../../families/rational-bouquets/index.md)
indexed by $\mathcal P(\mathbb R)$, allowing finite exceptions at the added point.
