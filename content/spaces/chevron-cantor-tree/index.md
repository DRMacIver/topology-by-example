---
name: Cantor tree in the chevron topology
aliases: [full binary tree of height $\omega+1$ in the chevron topology]
family: binary-chevron
hypothesis: [chevron, infinite, countable, short]
hypothesis_phrase: 'the tests prescribe prefixes and $I$ has order type $\omega$'
order: 1
witness: {I: 'ℕ', whole: 'true'}
witness_proofs: {chevron: rfl, short: TopologyByExample.BinaryChevron.nat_finite}
example: 'the natural numbers with prefix tests'
example_name: the chevron Cantor tree
construction: base
lean:
  module: TopologyByExample.Spaces.BinaryChevronExamples
forms:
  subject: the Cantor tree in the chevron topology
---
## Definition

Take the [full binary tree](../../families/binary-chevron/index.md) with
prefix tests over a countably infinite well-order in which each element
has finitely many predecessors. Such an order has type $\omega$.
For $I=\mathbb N$ the nodes are the finite and infinite binary strings.

## Description

The finite strings are [isolated](../../families/binary-chevron/results/isolated.md).
The infinite strings form a [copy](../../families/binary-chevron/results/top-level.md)
of the [Cantor set](../cantor-set/index.md). The whole tree is
[second countable](../../families/binary-chevron/values/second-countable.md).
