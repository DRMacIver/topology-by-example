---
name: 'Space of sequences with at most one infinite term and finite binary sequences as labels'
aliases: []
family: single-infinite-term
hypothesis: [no-maximal, separative]
order: 1
witness: {P: 'TopologyByExample.BinaryTree'}
witness_proofs:
  separative: 'TopologyByExample.BinaryTree.separative'
example: 'the space of sequences with at most one infinite term and finite binary sequences as labels'
example_name: 'the space of sequences with at most one infinite term and finite binary sequences as labels'
construction: base
lean:
  module: TopologyByExample.Spaces.HiddenValueSpaces
forms:
  subject: 'the space of sequences with at most one infinite term and finite binary sequences as labels'
---
## Definition

Let $P$ be the set of finite sequences of $0$s and $1$s, ordered by extension. It [is separative and has no maximal element](../../glossary/layered-topology.md). The space is the [space of sequences with at most one infinite term](../../families/single-infinite-term/index.md) for this ordered set $P$.

## Description

The space is a [totally separated](../../families/single-infinite-term/values/totally-separated.md) space with $\mathfrak c$ points. It is [separable](../../families/single-infinite-term/values/separable.md) and [sequentially compact](../../families/single-infinite-term/values/sequentially-compact.md). It is [semiregular](../../families/single-infinite-term/values/semiregular.md) and [a union of countably many nowhere dense sets](../../families/single-infinite-term/values/meagre.md).
