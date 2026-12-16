---
name: The MAD Ψ-space
aliases:
- Mrówka–Isbell space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.MADPsiSpace
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
references:
- source: gillman-jerison
  locator: Problem 5I, p. 79
forms:
  subject: the MAD Ψ-space
---
## Definition

Code the finite binary strings by distinct natural numbers. For each infinite binary sequence, take the infinite set of codes of its finite initial segments. Two distinct infinite binary sequences agree on only finitely many initial segments, so the resulting $\mathfrak{c}$ infinite subsets of $\mathbb{N}$ have pairwise finite intersections. Using Zorn's lemma, extend this collection to a [maximal almost-disjoint family](../../theorems/almost-disjoint-maximal-extension.md) $\mathcal{A}$ of infinite subsets of $\mathbb{N}$. Here *almost-disjoint* means that distinct members have finite intersection, and *maximal* means that no further infinite subset of $\mathbb{N}$ can be adjoined while preserving this property.

The **MAD Ψ-space** has underlying set $\mathbb{N} \sqcup P$, where $P = \{p_A : A \in \mathcal{A}\}$ is a set of distinct *added points* indexed by $\mathcal{A}$. Give each $n \in \mathbb{N}$ the isolated singleton neighbourhood $\{n\}$, and give each $p_A \in P$ the neighbourhood base
$$
\{\{p_A\} \cup (A \setminus F) : F \subseteq \mathbb{N} \text{ finite}\}.
$$
This defines a topology because the intersection of two basic neighbourhoods at $p_A$ is again of this form, and every point of $A \setminus F$ is isolated.

## Description

The space is [first countable](first-countable.md), [Hausdorff](t2.md), [zero-dimensional](zero-dimensional.md), [scattered](scattered.md) and [separable](separable.md) (with $\mathbb{N}$ dense), has [cardinality $\mathfrak{c}$](cardinality-c.md), and every point has a [compact neighbourhood](weakly-locally-compact.md). Maximality of $\mathcal{A}$ makes the space [pseudocompact](pseudocompact.md), while the uncountable closed discrete set $P$ prevents [countable compactness](countably-compact.md) and [countable paracompactness](countably-paracompact.md), even though the space is [countably metacompact](countably-metacompact.md).
