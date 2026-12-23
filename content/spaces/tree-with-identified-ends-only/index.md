---
name: 'σ-compact tree with identified pairs of ends'
aliases: []
family: trees-with-identified-ends
hypothesis: [no-other-ends]
order: 2
witness: {B: '(∅ : Set TopologyByExample.BranchingSequences.Seqs)'}
witness_proofs:
  no-other-ends: 'Eq.refl (∅ : Set TopologyByExample.BranchingSequences.Seqs)'
example: 'the σ-compact tree with identified pairs of ends'
example_name: 'the σ-compact tree with identified pairs of ends'
construction: base
lean:
  module: TopologyByExample.Spaces.GluedBranchingSequences
forms:
  subject: 'the σ-compact tree with identified pairs of ends'
---
## Definition

Let $T$ be the compact tree of sequences $(t_0,t_1,\dots)$ in the definition of the [trees with identified ends](../../families/trees-with-identified-ends/index.md). Its *ends* are the sequences in $T$ without a zero. The definition also gives countably many pairs $(x_i,y_i)$ of ends. Let $L\subseteq T$ be the subspace that consists of all points that are not ends and of the points $x_i$ and $y_i$ for all $i$. The space arises from $L$ when we identify $x_i$ and $y_i$ for every $i$. A base consists of the sets $W^\circ$ for the open sets $W\subseteq L$, where $W^\circ$ is the set of all points of the space all of whose representatives belong to $W$.

## Description

The space is [second countable](../../families/trees-with-identified-ends/values/second-countable.md), [semiregular](../../families/trees-with-identified-ends/values/semiregular.md) and [strongly connected](../../families/trees-with-identified-ends/values/strongly-connected.md). It is also [path connected](../../families/trees-with-identified-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-identified-ends/values/locally-path-connected.md), and it has a [countable subset whose complement is totally disconnected](../../families/trees-with-identified-ends/values/has-countable-dispersion-set.md). It is [$\sigma$-compact](../../families/trees-with-identified-ends/values/sigma-compact.md).
