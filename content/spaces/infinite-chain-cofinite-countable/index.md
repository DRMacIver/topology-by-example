---
name: Infinite-chain extension of a countably infinite cofinite space
hypothesis: [countable, cofinite]
hypothesis_phrase: '$Z$ is countably infinite with the cofinite topology'
order: 1
witness: {Z: 'CofiniteTopology ℕ', o: 'CofiniteTopology.of (0 : ℕ)'}
witness_proofs:
  cofinite: TopologyByExample.HasCofiniteTopology.canonical
  countable: TopologyByExample.CofiniteTopology.countable
example: 'the cofinite natural numbers with $o=0$'
example_name: the infinite-chain extension of the cofinite naturals
forms:
  subject: an infinite-chain extension of a countably infinite cofinite space
family: infinite-chain-extensions
construction: base
lean:
  module: TopologyByExample.Spaces.InfiniteChainExamples
---
## Definition

Take the [infinite-chain extension](../../families/infinite-chain-extensions/index.md)
of a countably infinite cofinite space. For example, use the
[cofinite naturals](../cofinite-naturals/index.md) marked at $0$.

## Description

The extension is [second countable](../../families/infinite-chain-extensions/values/second-countable.md)
and [Noetherian](../../families/infinite-chain-extensions/values/noetherian.md).
No path [joins distinct old points](../../families/infinite-chain-extensions/values/not-path-connected.md).
