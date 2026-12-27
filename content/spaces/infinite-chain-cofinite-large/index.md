---
name: Infinite-chain extension of a cofinite space of size at least continuum
hypothesis: [large, cofinite]
hypothesis_phrase: '$Z$ has the cofinite topology and $|Z|\geq\mathfrak c$'
order: 2
witness: {Z: 'CofiniteTopology ℝ', o: 'CofiniteTopology.of (0 : ℝ)'}
witness_proofs:
  cofinite: TopologyByExample.HasCofiniteTopology.canonical
  large: TopologyByExample.InfiniteChain.continuum_le_cofinite_real
example: 'the cofinite real line with $o=0$'
example_name: the infinite-chain extension of the cofinite real line
forms:
  subject: an infinite-chain extension of a cofinite space of size at least continuum
family: infinite-chain-extensions
construction: base
lean:
  module: TopologyByExample.Spaces.InfiniteChainExamples
---
## Definition

Take the [infinite-chain extension](../../families/infinite-chain-extensions/index.md)
of a cofinite space of cardinality at least $\mathfrak c$. For example,
use the [cofinite real line](../cofinite-reals/index.md) marked at $0$.

## Description

The extension is [contractible](../../families/infinite-chain-extensions/values/contractible.md)
and [locally path connected](../../families/infinite-chain-extensions/values/locally-path-connected.md).
It is [Fréchet–Urysohn](../../families/infinite-chain-extensions/values/frechet-urysohn-cofinite.md)
but [fails first countability](../../families/infinite-chain-extensions/values/not-first-countable-cofinite.md).
