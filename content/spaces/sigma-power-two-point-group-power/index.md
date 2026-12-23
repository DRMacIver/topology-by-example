---
name: '$\Sigma$-power of a totally disconnected compact metrizable group, with index set of cardinality $2^{\mathfrak c}$'
aliases: ['$\Sigma$-product of copies of the two-point discrete space, with index set of cardinality $2^{\mathfrak c}$']
family: sigma-powers
hypothesis: [uncountable, power, totally-disconnected-factor]
order: 4
witness: {I: 'Set ℝ', M: 'Multiplicative (ZMod 2)'}
witness_proofs:
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$ and the group with two elements'
example_name: 'the $\Sigma$-power of the group with two elements with index set $\mathcal P(\mathbb R)$'
construction: base
lean:
  module: TopologyByExample.Theorems.SigmaPowers
forms:
  subject: 'the $\Sigma$-power of a totally disconnected compact metrizable group with index set of cardinality $2^{\mathfrak c}$'
---
## Definition

Take the [$\Sigma$-power](../../families/sigma-powers/index.md) of a totally disconnected compact metrizable group on an index set
of cardinality $2^{\mathfrak c}$, for example the $\Sigma$-power of the group with two elements and the discrete topology, on the index set $\mathcal P(\mathbb R)$.
