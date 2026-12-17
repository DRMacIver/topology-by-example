---
name: 'Cocountable sequence wedge with $\mathfrak c$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, sequences, cocountable, continuum]
order: 4
witness: {I: 'ℝ', b: 'false', c: 'true'}
witness_proofs:
  sequences: 'rfl'
  cocountable: 'rfl'
  continuum: 'Cardinal.mk_real'
example: '$\mathbb R$'
construction: base
forms:
  subject: 'the cocountable sequence wedge with $\mathfrak c$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
the space of finitely supported real sequences
indexed by $\mathbb R$, allowing countable exceptions at the common point.
