---
name: 'Lexicographic Hilbert cube wedge with $2^{\mathfrak c}$ arms'
aliases: []
family: lex-cube-wedges
hypothesis: [uncountable, power]
order: 2
witness: {I: 'Set ℝ'}
witness_proofs:
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the lexicographic Hilbert cube wedge with $2^{\mathfrak c}$ arms'
---
## Definition

Take the [wedge](../../families/lex-cube-wedges/index.md) of copies of
the [lexicographic Hilbert cube](../lexicographic-hilbert-cube/index.md)
indexed by $\mathcal P(\mathbb R)$, allowing finite exceptions at the common point.
