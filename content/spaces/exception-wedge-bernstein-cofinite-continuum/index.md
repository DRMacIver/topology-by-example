---
name: 'Cofinite Bernstein wedge with $\mathfrak c$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, bernstein, cofinite, continuum]
order: 7
witness: {I: 'ℝ', b: 'true', c: 'false'}
witness_proofs:
  bernstein: 'rfl'
  cofinite: 'rfl'
  continuum: 'Cardinal.mk_real'
example: '$\mathbb R$'
construction: base
forms:
  subject: 'the cofinite Bernstein wedge with $\mathfrak c$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
Bernstein’s connected set
indexed by $\mathbb R$, allowing finite exceptions at the common point.
