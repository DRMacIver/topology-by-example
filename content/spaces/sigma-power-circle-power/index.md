---
name: '$\Sigma$-power of a path connected and locally path connected compact metrizable group, with index set of cardinality $2^{\mathfrak c}$'
aliases: ['$\Sigma$-product of copies of the circle, with index set of cardinality $2^{\mathfrak c}$']
family: sigma-powers
hypothesis: [uncountable, power, path-connected-factor, locally-path-connected-factor]
order: 2
witness: {I: 'Set ℝ', M: 'Circle'}
witness_proofs:
  uncountable: 'Set.singleton_injective.uncountable'
  power: 'by dsimp only; rw [Cardinal.mk_set, Cardinal.mk_real]'
example: '$\mathcal P(\mathbb R)$ and the circle group'
example_name: 'the $\Sigma$-power of the circle group with index set $\mathcal P(\mathbb R)$'
construction: base
lean:
  module: TopologyByExample.Theorems.SigmaPowers
forms:
  subject: 'the $\Sigma$-power of a path connected and locally path connected compact metrizable group with index set of cardinality $2^{\mathfrak c}$'
---
## Definition

Take the [$\Sigma$-power](../../families/sigma-powers/index.md) of a path connected and locally path connected compact metrizable group on an index set
of cardinality $2^{\mathfrak c}$, for example the $\Sigma$-power of the [circle](../circle/index.md) of complex numbers of modulus one, with multiplication, on the index set $\mathcal P(\mathbb R)$.
