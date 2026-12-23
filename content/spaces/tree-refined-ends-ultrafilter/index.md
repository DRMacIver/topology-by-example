---
name: 'Tree with a free ultrafilter at an end'
aliases: []
family: trees-with-refined-ends
hypothesis: [ends, not-compact, countably-tight, not-sequential, sigma-compact]
order: 3
witness: {Y: 'TopologyByExample.EndTree.Pt (Filter.hyperfilter ℕ : Filter ℕ)', i: 'TopologyByExample.EndTree.mark (Filter.hyperfilter ℕ : Filter ℕ)'}
witness_proofs:
  ends: 'TopologyByExample.EndTree.isEnds_mark Filter.hyperfilter_le_cofinite'
  not-compact: 'TopologyByExample.EndTree.hyperfilter_not_compactSpace'
  countably-tight: 'TopologyByExample.EndTree.hyperfilter_countablyTightSpace'
  not-sequential: 'TopologyByExample.EndTree.Pt.not_sequentialSpace'
  sigma-compact: 'TopologyByExample.EndTree.pt_sigmaCompactSpace'
example: 'the tree with a free ultrafilter at an end'
example_name: 'the tree with a free ultrafilter at an end'
construction: base
lean:
  module: TopologyByExample.Spaces.EndTreeValues
forms:
  subject: 'the tree with a free ultrafilter at an end'
---
## Definition

Let $C=\{0,1\}^{\mathbb N}$ be the Cantor set. Let $\mathcal F$ be a [free ultrafilter](../../glossary/filter-and-ultrafilter.md) on $\mathbb N$. The space $Y=\mathbb N\cup\{\infty\}$ has the following topology. All points of $\mathbb N$ are isolated, and a set that contains $\infty$ is open if its intersection with $\mathbb N$ belongs to $\mathcal F$. The map $i:Y\to C$ has the value the sequence of zeros for $p=\infty$, and the sequence whose only nonzero digit has the index $p$ for $p\in\mathbb N$. It is injective. It is continuous at $\infty$, since for every $m$ the digit with index $m$ of $i(n)$ is $0$ for all $n\ne m$, and free ultrafilters contain all sets with finite complement. Moreover, its image is the closed set of all sequences with at most one nonzero digit. The space is the [tree with refined ends](../../families/trees-with-refined-ends/index.md) given by $i$.

The countable space $Y$ is countably tight and $\sigma$-compact. It is not compact: one of the sets of even and of odd numbers does not belong to $\mathcal F$, and it is an infinite closed discrete subset. It is not sequential. The set $\mathbb N$ is not closed in $Y$, since $\varnothing\notin\mathcal F$. Suppose that a sequence $(n_k)$ in $\mathbb N$ converges to $\infty$. It has infinitely many different terms, because $Y\setminus\{n\}$ is a neighbourhood of $\infty$ for every $n\in\mathbb N$, so no term is repeated infinitely often. So there are disjoint infinite sets $A$ and $B$ of terms such that each of $A$ and $B$ is the set of terms of a subsequence. The complement of one of them belongs to $\mathcal F$, so it gives a neighbourhood of $\infty$ that contains no term of this subsequence. This is a contradiction. So no sequence in $\mathbb N$ converges to $\infty$. Hence $\mathbb N$ contains all limits of its convergent sequences, although it is not closed.

## Description

The space is a [functionally Hausdorff](../../families/trees-with-refined-ends/values/functionally-hausdorff.md), [path connected](../../families/trees-with-refined-ends/values/path-connected.md) and [locally path connected](../../families/trees-with-refined-ends/values/locally-path-connected.md) space with a [countable subset whose complement is totally disconnected](../../families/trees-with-refined-ends/values/has-countable-dispersion-set.md). It is [pseudocompact](../../families/trees-with-refined-ends/values/pseudocompact.md), but it is [not semiregular](../../families/trees-with-refined-ends/values/semiregular.md). It is [countably tight](../../families/trees-with-refined-ends/values/countable-tightness.md) and [$\sigma$-compact](../../families/trees-with-refined-ends/values/sigma-compact.md), but [not sequential](../../families/trees-with-refined-ends/values/sequential.md).
