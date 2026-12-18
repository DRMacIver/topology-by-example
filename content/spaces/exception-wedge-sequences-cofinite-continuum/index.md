---
name: 'Cofinite sequence wedge with $\mathfrak c$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, sequences, cofinite, continuum]
order: 1
witness: {I: 'ℝ', b: 'false', c: 'false'}
witness_proofs:
  sequences: 'rfl'
  cofinite: 'rfl'
  continuum: 'Cardinal.mk_real'
example: '$\mathbb R$'
construction: base
forms:
  subject: 'the cofinite sequence wedge with $\mathfrak c$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
the space of finitely supported real sequences
indexed by $\mathbb R$, allowing finite exceptions at the common point.
