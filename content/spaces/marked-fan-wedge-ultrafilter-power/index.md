---
name: 'Marked fan wedge with ultrafilter convergence and $2^{\mathfrak c}$ arms'
aliases: []
family: marked-fan-wedges
hypothesis: [uncountable, ultrafilter, power]
order: 5
witness: {I: 'Set ℝ', c: 'true'}
witness_proofs:
  ultrafilter: 'rfl'
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$'
construction: base
forms:
  subject: 'the marked fan wedge with ultrafilter convergence and $2^{\mathfrak c}$ arms'
---
## Definition

Take the [marked wedge](../../families/marked-fan-wedges/index.md)
with $I=\mathcal P(\mathbb R)$ and ultrafilter convergence of the marks.
