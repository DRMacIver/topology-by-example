---
name: 'Space of orbits of families with hidden root values of cardinality $2^{\mathfrak c}$ with finite binary sequences as labels'
aliases: []
family: hidden-root-orbits
hypothesis: [no-maximal, separative, power]
order: 2
witness: {I: 'Set TopologyByExample.HiddenTree.Cantor', P: 'TopologyByExample.BinaryTree'}
witness_proofs:
  separative: 'TopologyByExample.BinaryTree.separative'
  power: 'TopologyByExample.HiddenValues.mk_set_cantor'
example: 'the space of orbits of families with hidden root values of cardinality $2^{\mathfrak c}$ with finite binary sequences as labels'
example_name: 'the space of orbits of families with hidden root values of cardinality $2^{\mathfrak c}$ with finite binary sequences as labels'
construction: base
lean:
  module: TopologyByExample.Spaces.HiddenValueSpaces
forms:
  subject: 'the space of orbits of families with hidden root values of cardinality $2^{\mathfrak c}$ with finite binary sequences as labels'
---
## Definition

Let $I$ be a set with $|I|=2^{\mathfrak c}$, for example the set of all subsets of the Cantor set. Let $P$ be the set of finite sequences of $0$s and $1$s, ordered by extension. It [is separative and has no maximal element](../../glossary/layered-topology.md). The space is the [space of orbits of families with hidden root values](../../families/hidden-root-orbits/index.md) for these parameters.

## Description

The space is a [strongly connected](../../families/hidden-root-orbits/values/strongly-connected.md) and [locally connected](../../families/hidden-root-orbits/values/locally-connected.md) [Hausdorff](../../families/hidden-root-orbits/values/t2.md) space with $2^{\mathfrak c}$ points, and [all its paths are constant](../../families/hidden-root-orbits/values/totally-path-disconnected.md). It is [sequentially compact](../../families/hidden-root-orbits/values/sequentially-compact.md). It satisfies the [countable chain condition](../../families/hidden-root-orbits/values/countable-chain-condition.md), but it is [not separable](../../families/hidden-root-orbits/values/separable.md). It is [semiregular](../../families/hidden-root-orbits/values/semiregular.md) and [a union of countably many nowhere dense sets](../../families/hidden-root-orbits/values/meagre.md).
