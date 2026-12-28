---
name: Finite-coordinate tree on an order larger than the continuum
family: binary-chevron
hypothesis: [single, huge]
hypothesis_phrase: 'the tests prescribe single bits and $|I|>\mathfrak c$'
order: 6
witness: {I: 'TopologyByExample.BinaryChevron.LargeIndex', whole: 'false'}
witness_proofs:
  single: rfl
  huge: TopologyByExample.BinaryChevron.continuum_lt_largeIndex
example: 'the initial ordinal of $2^{\mathfrak c}$ with single-bit tests'
example_name: 'the finite-coordinate tree on the initial ordinal of $2^{\mathfrak c}$'
construction: base
lean:
  module: TopologyByExample.Spaces.BinaryChevronExamples
forms:
  subject: a finite-coordinate tree on an order larger than the continuum
---
## Definition

Take the [full binary tree](../../families/binary-chevron/index.md) with
single-bit tests over a well-order whose cardinality exceeds $\mathfrak c$.
For example, take the least ordinal of cardinality $2^{\mathfrak c}$.

## Description

The top level [contains $\beta\mathbb N$](../../families/binary-chevron/values/contains-beta-nat.md).
There are too many coordinates for the tree to have
[a countable dense set](../../families/binary-chevron/values/not-separable.md).
