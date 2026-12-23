---
name: 'Tree with an isolated limit end'
aliases: []
family: trees-with-refined-ends
hypothesis: [ends, not-compact, second-countable, sigma-compact]
order: 6
witness: {Y: 'TopologyByExample.EndTree.Pt ⊥', i: 'TopologyByExample.EndTree.mark ⊥'}
witness_proofs:
  ends: 'TopologyByExample.EndTree.isEnds_mark bot_le'
  not-compact: 'TopologyByExample.EndTree.isolated_not_compactSpace'
  second-countable: '⟨⟨TopologyByExample.EndTree.Pt.infty⟩, TopologyByExample.EndTree.isolated_secondCountableTopology⟩'
  sigma-compact: 'TopologyByExample.EndTree.pt_sigmaCompactSpace'
example: 'the tree with an isolated limit end'
example_name: 'the tree with an isolated limit end'
construction: base
lean:
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: 'the tree with an isolated limit end'
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. Let $Y=\mathbb N\cup\{\infty\}$ be a countable set with the discrete topology. The map $i:Y\to C$ has the value the sequence of zeros for $p=\infty$, and the sequence whose only nonzero digit has the index $p$ for $p\in\mathbb N$. It is continuous and injective, and its image is the closed set of all sequences with at most one nonzero digit. The space $Y$ is second countable and $\sigma$-compact, since it is countable and discrete. It is not compact, since it is infinite and discrete. The space is the [tree with refined ends](../../families/trees-with-refined-ends/index.md) given by $i$. So the ends given by $i(n)$ with $n\in\mathbb N$ do not converge to the end given by $i(\infty)$ in the refined topology.

## Description

The space is a [functionally Hausdorff](../../families/trees-with-refined-ends/values/functionally-hausdorff.md), [path connected](../../families/trees-with-refined-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-refined-ends/values/locally-path-connected.md) space with a [countable subset whose complement is totally disconnected](../../families/trees-with-refined-ends/values/has-countable-dispersion-set.md). It is [pseudocompact](../../families/trees-with-refined-ends/values/pseudocompact.md), but it is [not semiregular](../../families/trees-with-refined-ends/values/semiregular.md). It is [second countable](../../families/trees-with-refined-ends/values/second-countable.md) and [$\sigma$-compact](../../families/trees-with-refined-ends/values/sigma-compact.md).
