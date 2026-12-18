---
name: 'Marked fan wedge with ordinary convergence and more than $2^{\mathfrak c}$ arms'
aliases: []
family: marked-fan-wedges
hypothesis: [uncountable, ordinary, large]
order: 3
witness: {I: 'Set (Set ℝ)', c: 'false'}
witness_proofs:
  ordinary: 'rfl'
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the marked fan wedge with ordinary convergence and more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [marked wedge](../../families/marked-fan-wedges/index.md)
with $I=\mathcal P(\mathcal P(\mathbb R))$ and ordinary convergence of the marks.
