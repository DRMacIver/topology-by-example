---
name: Finite-coordinate tree on an order of size continuum
family: binary-chevron
hypothesis: [single, small, large]
hypothesis_phrase: 'the tests prescribe single bits and $|I|=\mathfrak c$'
order: 5
witness: {I: 'TopologyByExample.BinaryChevron.Index', whole: 'false'}
witness_proofs:
  single: rfl
  small: TopologyByExample.BinaryChevron.mk_index.le
  large: TopologyByExample.BinaryChevron.mk_index.ge
example: 'the initial ordinal of $\mathfrak c$ with single-bit tests'
example_name: 'the finite-coordinate tree on the initial ordinal of $\mathfrak c$'
construction: base
lean:
  module: TopologyByExample.Spaces.BinaryChevronExamples
forms:
  subject: a finite-coordinate tree on an order of size continuum
---
## Definition

Take the [full binary tree](../../families/binary-chevron/index.md) with
single-bit tests over a well-order of cardinality $\mathfrak c$.
For example, take the least ordinal of this cardinality.

## Description

The tree is [separable](../../families/binary-chevron/values/separable.md),
[sequentially compact](../../families/binary-chevron/values/sequentially-compact.md)
and [totally disconnected](../../families/binary-chevron/values/totally-disconnected.md).
Its full branches contain
[a copy of $\beta\mathbb N$](../../families/binary-chevron/values/contains-beta-nat.md).
