---
name: 'Cocountable Bernstein wedge with $\mathfrak c$ arms'
aliases: []
family: exception-wedges
hypothesis: [uncountable, bernstein, cocountable, continuum]
order: 10
witness: {I: 'ℝ', b: 'true', c: 'true'}
witness_proofs:
  bernstein: 'rfl'
  cocountable: 'rfl'
  continuum: 'Cardinal.mk_real'
example: '$\mathbb R$'
construction: base
forms:
  subject: 'the cocountable Bernstein wedge with $\mathfrak c$ arms'
---
## Definition

Take the [wedge](../../families/exception-wedges/index.md) of copies of
Bernstein’s connected set
indexed by $\mathbb R$, allowing countable exceptions at the common point.
