---
name: Tree of a maximal almost disjoint family
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FilterTree.FamilyTree
  module: TopologyByExample.Theorems.FilterWords.CountableValues
forms:
  subject: the tree of a maximal almost disjoint family
---
## Definition

Let $\mathcal A$ be an [infinite maximal almost disjoint family](../../theorems/infinite-maximal-almost-disjoint-family.md) of subsets of $\mathbb N$. So the members of $\mathcal A$ are infinite, two different members have a finite intersection, and every infinite subset of $\mathbb N$ has an infinite intersection with some member. Let $I$ be the ideal of all sets $S\subseteq\mathbb N$ for which there are $A_1,\dots,A_k\in\mathcal A$ such that $S\setminus(A_1\cup\dots\cup A_k)$ is finite. The space is the [tree $T(I)$ of this ideal](../summable-filter-tree/index.md): its points are the finite sequences of natural numbers, and a set $W$ is open if for each $s\in W$ the set of all $n$ with $\operatorname{cone}(s\frown n)\not\subseteq W$ belongs to $I$.

- (F) *A member $S$ of $I$ has an infinite intersection with only finitely many $A\in\mathcal A$.* Indeed, let $S\setminus(A_1\cup\dots\cup A_k)$ be finite. If $S\cap A$ is infinite, then so is $A_i\cap A$ for some $i$, and $A=A_i$.

The ideal has the two properties that are required for the construction. It contains all finite sets, and it does not contain $\mathbb N$ by (F), as $\mathcal A$ is infinite. An infinite set $S\subseteq\mathbb N$ has an infinite intersection with some $A\in\mathcal A$, and $S\cap A\in I$.

## Description

The space is [countable](countable.md) and has [countable $\pi$-weight](countable-pi-weight.md), and [only sequences that are eventually constant converge](sequentially-discrete.md). It has [countable strong fan tightness](countable-strong-fan-tightness.md). It has no isolated points and is [not a Baire space](baire.md).
