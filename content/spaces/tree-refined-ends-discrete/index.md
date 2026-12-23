---
name: 'Tree with a discrete set of ends'
aliases: []
family: trees-with-refined-ends
hypothesis: [ends, not-compact, first-countable, not-lindelof, perfect]
order: 2
witness: {Y: 'TopologyByExample.EndTree.Discrete', i: 'TopologyByExample.EndTree.Discrete.val'}
witness_proofs:
  ends: 'TopologyByExample.EndTree.isEnds_discrete'
  not-compact: 'TopologyByExample.EndTree.discrete_not_compactSpace'
  first-countable: 'inferInstance'
  not-lindelof: 'TopologyByExample.EndTree.discrete_not_lindelofSpace'
  perfect: 'TopologyByExample.EndTree.discrete_isGδ'
example: 'the tree with a discrete set of ends'
example_name: 'the tree with a discrete set of ends'
construction: base
lean:
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: 'the tree with a discrete set of ends'
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. Let $Y$ be the set $C$ with the discrete topology, and let $i:Y\to C$ be the identity map. It is continuous and injective, and its image is $C$. The space $Y$ is first countable, and all of its subsets are open. It is not Lindelöf, and in particular not compact, because $C$ is uncountable. The space is the [tree with refined ends](../../families/trees-with-refined-ends/index.md) given by $i$. For $x\in C$ the sets $\{[x,1]\}\cup\{[y,t]\in V:t<1\}$ for the neighbourhoods $V$ of $[x,1]$ in the topology of the compact tree form a neighbourhood base at the end $[x,1]$.

## Description

The space is a [functionally Hausdorff](../../families/trees-with-refined-ends/values/functionally-hausdorff.md), [path connected](../../families/trees-with-refined-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-refined-ends/values/locally-path-connected.md) space with a [countable subset whose complement is totally disconnected](../../families/trees-with-refined-ends/values/has-countable-dispersion-set.md). It is [pseudocompact](../../families/trees-with-refined-ends/values/pseudocompact.md), but it is [not semiregular](../../families/trees-with-refined-ends/values/semiregular.md). It is [first countable](../../families/trees-with-refined-ends/values/first-countable.md) and [countably metacompact](../../families/trees-with-refined-ends/values/countably-metacompact.md). The set of ends is an uncountable closed discrete subset, and so the space is [not Lindelöf](../../families/trees-with-refined-ends/values/not-lindelof.md).
