---
name: Infinite-chain extension of a countable Fréchet–Urysohn KC space with singleton irreducibles off the mark
aliases: [Infinite-chain extension of van Douwen’s space]
hypothesis: [countable, kc, frechet, singletons]
hypothesis_phrase: '$Z$ is countable, KC and Fréchet–Urysohn, with every $k$-irreducible subset missing $o$ a singleton'
order: 3
witness:
  Z: TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample.Z
  o: TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample.z₀
witness_proofs:
  singletons: 'TopologyByExample.InfiniteChain.vanDouwen_singletonsAway TopologyByExample.MADSlicing.labelledFamily TopologyByExample.OpenProblems.Solutions.CoSober.KernelExample.z₀'
example: 'van Douwen’s space with $o=0$'
example_name: the infinite-chain extension of van Douwen’s space
references:
  - {source: xu-xu-ji-qiu-2026-kernel-retracts, locator: 'Proposition 3.4, §4 and Theorem 8.1'}
forms:
  subject: an infinite-chain extension of a countable Fréchet–Urysohn KC space with singleton irreducibles off the mark
family: infinite-chain-extensions
construction: base
lean:
  module: TopologyByExample.Spaces.InfiniteChainExamples
---
## Definition

Take the [infinite-chain extension](../../families/infinite-chain-extensions/index.md)
of a countable Fréchet–Urysohn KC space $Z$ in which every
[$k$-irreducible](../../families/infinite-chain-extensions/results/co-sobriety.md)
subset missing $o$ is a singleton. One example uses
[van Douwen’s space](../van-douwen-space/index.md) marked at $0$.

## Description

This is a [co-sober space with a non-co-sober kernel image](../../families/infinite-chain-extensions/results/kernel-example.md).
It is [compact](../../families/infinite-chain-extensions/values/compact.md)
and [coherent](../../families/infinite-chain-extensions/values/coherent.md)
but [fails core compactness](../../families/infinite-chain-extensions/values/not-core-compact.md).
