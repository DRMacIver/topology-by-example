---
name: Tree of a product ideal
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FilterTree.ProductTree
  module: TopologyByExample.Theorems.FilterWords.CountableValues
forms:
  subject: the tree of the product ideal
---
## Definition

Let $I$ be the ideal on $\mathbb N\times\mathbb N$ that consists of all sets $S$ such that for almost all $a\in\mathbb N$ the column $\{b:(a,b)\in S\}$ is finite. The space is the [tree $T(I)$ of this ideal](../summable-filter-tree/index.md): its points are the finite sequences in $\mathbb N\times\mathbb N$, and a set $W$ is open if for each $s\in W$ the set of all $n\in\mathbb N\times\mathbb N$ with $\operatorname{cone}(s\frown n)\not\subseteq W$ belongs to $I$.

The ideal has the two properties that are required for this construction. It contains all finite sets, but not $\mathbb N\times\mathbb N$. Every infinite set $S\subseteq\mathbb N\times\mathbb N$ contains an infinite member of $I$. If all columns of $S$ are finite, then $S\in I$. Otherwise an infinite column of $S$ gives such a member.

## Description

The space is [countable](countable.md) and has [countable $\pi$-weight](countable-pi-weight.md), and [only sequences that are eventually constant converge](sequentially-discrete.md). It has the [Pytkeev property](pytkeev.md). It has no isolated points and is [not a Baire space](baire.md).
