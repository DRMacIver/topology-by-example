---
name: 'Space of families with hidden root values of cardinality $2^{\mathfrak c}$ with finite binary sequences as labels'
aliases: []
family: hidden-root-families
hypothesis: [no-maximal, separative, power]
order: 3
witness: {I: 'Set TopologyByExample.HiddenTree.Cantor', P: 'TopologyByExample.BinaryTree'}
witness_proofs:
  separative: 'TopologyByExample.BinaryTree.separative'
  power: 'TopologyByExample.HiddenValues.mk_set_cantor'
example: 'the space of families with hidden root values of cardinality $2^{\mathfrak c}$ with finite binary sequences as labels'
example_name: 'the space of families with hidden root values of cardinality $2^{\mathfrak c}$ with finite binary sequences as labels'
construction: base
lean:
  module: TopologyByExample.Spaces.HiddenValueSpaces
forms:
  subject: 'the space of families with hidden root values of cardinality $2^{\mathfrak c}$ with finite binary sequences as labels'
---
## Definition

Let $I$ be a set with $|I|=2^{\mathfrak c}$, for example the set of all subsets of the Cantor set. Let $P$ be the set of finite sequences of $0$s and $1$s, ordered by extension. It [is separative and has no maximal element](../../glossary/layered-topology.md). The space is the [space of families with hidden root values](../../families/hidden-root-families/index.md) for these parameters.

## Description

The space is a [connected](../../families/hidden-root-families/values/connected.md) and [locally connected](../../families/hidden-root-families/values/locally-connected.md) [functionally Hausdorff](../../families/hidden-root-families/values/functionally-hausdorff.md) space with $2^{\mathfrak c}$ points, and [all its paths are constant](../../families/hidden-root-families/values/totally-path-disconnected.md). It is [sequentially compact](../../families/hidden-root-families/values/sequentially-compact.md). It satisfies the [countable chain condition](../../families/hidden-root-families/values/countable-chain-condition.md), but it is [not separable](../../families/hidden-root-families/values/separable.md). It is [semiregular](../../families/hidden-root-families/values/semiregular.md) and [a union of countably many nowhere dense sets](../../families/hidden-root-families/values/meagre.md).
