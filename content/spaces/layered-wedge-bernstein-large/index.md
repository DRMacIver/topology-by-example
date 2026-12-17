---
name: 'Layered Bernstein wedge with more than $2^{\mathfrak c}$ arms'
aliases: []
family: layered-wedges
hypothesis: [uncountable, bernstein, large]
order: 6
witness: {I: 'Set (Set ℝ)', b: 'true'}
witness_proofs:
  bernstein: 'rfl'
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the layered Bernstein wedge with more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/layered-wedges/index.md) of copies of
Bernstein’s connected set
with each layer indexed by $\mathcal P(\mathcal P(\mathbb R))$.
