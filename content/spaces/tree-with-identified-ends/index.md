---
name: 'Tree with identified pairs of ends'
aliases: []
family: trees-with-identified-ends
hypothesis: [all-ends]
order: 1
witness: {B: '(Set.univ : Set TopologyByExample.BranchingSequences.Seqs)'}
witness_proofs:
  all-ends: 'Eq.refl (Set.univ : Set TopologyByExample.BranchingSequences.Seqs)'
example: 'the tree with identified pairs of ends'
example_name: 'the tree with identified pairs of ends'
construction: base
lean:
  module: TopologyByExample.Spaces.GluedBranchingSequences
forms:
  subject: 'the tree with identified pairs of ends'
---
## Definition

Let $T$ be the compact tree of sequences $(t_0,t_1,\dots)$ in the definition of the [trees with identified ends](../../families/trees-with-identified-ends/index.md). Its *ends* are the sequences in $T$ without a zero. The definition also gives countably many pairs $(x_i,y_i)$ of ends. The space arises from $T$ when we identify $x_i$ and $y_i$ for every $i$. A base consists of the sets $W^\circ$ for the open sets $W\subseteq T$, where $W^\circ$ is the set of all points of the space all of whose representatives belong to $W$.

## Description

The space is [second countable](../../families/trees-with-identified-ends/values/second-countable.md), [semiregular](../../families/trees-with-identified-ends/values/semiregular.md) and [strongly connected](../../families/trees-with-identified-ends/values/strongly-connected.md). It is also [path connected](../../families/trees-with-identified-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-identified-ends/values/locally-path-connected.md), and it has a [countable subset whose complement is totally disconnected](../../families/trees-with-identified-ends/values/has-countable-dispersion-set.md). It is of [second category](../../families/trees-with-identified-ends/values/second-category.md) and [countably metacompact](../../families/trees-with-identified-ends/values/countably-metacompact.md).
