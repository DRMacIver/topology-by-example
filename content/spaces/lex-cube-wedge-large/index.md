---
name: 'Lexicographic Hilbert cube wedge with more than $2^{\mathfrak c}$ arms'
aliases: []
family: lex-cube-wedges
hypothesis: [uncountable, large]
order: 3
witness: {I: 'Set (Set ℝ)'}
witness_proofs:
  uncountable: '(Set.singleton_injective.comp Set.singleton_injective).uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$'
construction: base
forms:
  subject: 'the lexicographic Hilbert cube wedge with more than $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/lex-cube-wedges/index.md) of copies of
the [lexicographic Hilbert cube](../lexicographic-hilbert-cube/index.md)
indexed by $\mathcal P(\mathcal P(\mathbb R))$, allowing finite exceptions at the common point.
