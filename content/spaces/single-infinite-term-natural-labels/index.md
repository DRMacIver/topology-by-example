---
name: 'Space of sequences with at most one infinite term and natural numbers as labels'
aliases: []
family: single-infinite-term
hypothesis: [no-maximal, compatible]
order: 2
witness: {P: 'ℕ'}
witness_proofs:
  compatible: 'TopologyByExample.LayeredPairs.nat_compatible'
example: 'the space of sequences with at most one infinite term and natural numbers as labels'
example_name: 'the space of sequences with at most one infinite term and natural numbers as labels'
construction: base
lean:
  module: TopologyByExample.Spaces.HiddenValueSpaces
forms:
  subject: 'the space of sequences with at most one infinite term and natural numbers as labels'
---
## Definition

Let $P$ be the set of natural numbers with the usual order. It has no maximal element, and any two of its elements are compatible. The space is the [space of sequences with at most one infinite term](../../families/single-infinite-term/index.md) for this ordered set $P$.

## Description

The space is a [totally separated](../../families/single-infinite-term/values/totally-separated.md) space with $\mathfrak c$ points. It is [separable](../../families/single-infinite-term/values/separable.md) and [sequentially compact](../../families/single-infinite-term/values/sequentially-compact.md). It is [not semiregular](../../families/single-infinite-term/values/not-semiregular.md), and it is [a union of countably many nowhere dense sets](../../families/single-infinite-term/values/meagre.md).
