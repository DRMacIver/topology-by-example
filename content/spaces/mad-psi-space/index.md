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
  module: TopologyByExample.Spaces.MADPsiSpace
references:
- source: gillman-jerison
  locator: Problem 5I, p. 79
forms:
  subject: the MAD Ψ-space
---
## Definition

Code the finite binary strings by distinct natural numbers. For each infinite binary sequence, take the infinite set of codes of its finite initial segments. Distinct such sets have finite intersection. Choose a [maximal almost-disjoint family](../../theorems/almost-disjoint-maximal-extension.md) $\mathcal A$ of infinite subsets of $\mathbb N$ containing all these sets. Here *almost-disjoint* means that distinct members have finite intersection, and *maximal* means that no further infinite subset of $\mathbb N$ can be adjoined while preserving this property.

The **MAD Ψ-space** consists of the natural numbers and a distinct added point $p_A$ for every $A\in\mathcal A$. Each natural number is isolated. A neighbourhood base at $p_A$ consists of the sets $\{p_A\}\cup(A\setminus F)$, where $F\subseteq\mathbb N$ is finite.

## Description

The natural numbers are a [countable dense subset](separable.md). The space is [first countable](first-countable.md), [Hausdorff](t2.md) and [zero-dimensional](zero-dimensional.md), and each point has a [compact neighbourhood](weakly-locally-compact.md). Maximality makes it [pseudocompact](pseudocompact.md), while the infinite closed discrete set of added points prevents [countable compactness](countably-compact.md).
