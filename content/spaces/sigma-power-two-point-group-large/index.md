---
name: '$\Sigma$-power of a totally disconnected compact metrizable group, with index set of cardinality above $2^{\mathfrak c}$'
aliases: ['$\Sigma$-product of copies of the two-point discrete space, with index set of cardinality above $2^{\mathfrak c}$']
family: sigma-powers
hypothesis: [uncountable, large, totally-disconnected-factor]
order: 5
witness: {I: 'Set (Set ℝ)', M: 'Multiplicative (ZMod 2)'}
witness_proofs:
  uncountable: 'by dsimp only; have : Uncountable (Set ℝ) := Set.singleton_injective.uncountable; exact Set.singleton_injective.uncountable'
  large: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor _'
example: '$\mathcal P(\mathcal P(\mathbb R))$ and the group with two elements'
example_name: 'the $\Sigma$-power of the group with two elements with index set $\mathcal P(\mathcal P(\mathbb R))$'
construction: base
lean:
  module: TopologyByExample.Theorems.SigmaPowers
forms:
  subject: 'the $\Sigma$-power of a totally disconnected compact metrizable group with index set of cardinality above $2^{\mathfrak c}$'
---
## Definition

Take the [$\Sigma$-power](../../families/sigma-powers/index.md) of a totally disconnected compact metrizable group on an index set
of cardinality above $2^{\mathfrak c}$, for example the $\Sigma$-power of the group with two elements and the discrete topology, on the index set $\mathcal P(\mathcal P(\mathbb R))$.
