---
name: 'Tree with a split Cantor set of ends'
aliases: []
family: trees-with-refined-ends
hypothesis: [ends, not-compact, second-countable, not-sigma-compact, perfect]
order: 7
witness: {Y: 'TopologyByExample.EndTree.Split', i: '(Sum.elim Subtype.val Subtype.val : TopologyByExample.EndTree.Split → TopologyByExample.EndTree.Cantor)'}
witness_proofs:
  ends: 'TopologyByExample.EndTree.isEnds_split'
  not-compact: 'TopologyByExample.EndTree.split_not_compactSpace'
  second-countable: '⟨⟨Sum.inr ⟨_, 0, rfl⟩⟩, inferInstance⟩'
  not-sigma-compact: 'TopologyByExample.EndTree.Split.not_sigmaCompactSpace'
  perfect: 'fun _ ↦ TopologyByExample.EndTree.Split.isGδ'
example: 'the tree with a split Cantor set of ends'
example_name: 'the tree with a split Cantor set of ends'
construction: base
lean:
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: 'the tree with a split Cantor set of ends'
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. Let $Q\subseteq C$ be the countable set of all sequences with only finitely many nonzero digits. It is dense in $C$, and so is its complement. Let $Y$ be the topological sum of the subspaces $C\setminus Q$ and $Q$ of $C$. The identity map $i:Y\to C$ is continuous. The space $Y$ is metrizable and second countable, so every closed subset is a countable intersection of open sets. It is not $\sigma$-compact, and in particular not compact. For otherwise its closed subspace $C\setminus Q$ would be a union of countably many compact sets $K_n$. The complements of the sets $K_n$ in $C$ are open, and they are dense, since they contain $Q$. The complements of the points of the countable set $Q$ are open and dense as well. By the Baire category theorem some point of $C\setminus Q$ would belong to none of the sets $K_n$. The space is the [tree with refined ends](../../families/trees-with-refined-ends/index.md) given by $i$.

## Description

The space is a [functionally Hausdorff](../../families/trees-with-refined-ends/values/functionally-hausdorff.md), [path connected](../../families/trees-with-refined-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-refined-ends/values/locally-path-connected.md) space with a [countable subset whose complement is totally disconnected](../../families/trees-with-refined-ends/values/has-countable-dispersion-set.md). It is [pseudocompact](../../families/trees-with-refined-ends/values/pseudocompact.md), but it is [not semiregular](../../families/trees-with-refined-ends/values/semiregular.md). It is [second countable](../../families/trees-with-refined-ends/values/second-countable.md) and [countably metacompact](../../families/trees-with-refined-ends/values/countably-metacompact.md), but [not $\sigma$-compact](../../families/trees-with-refined-ends/values/not-sigma-compact.md).
