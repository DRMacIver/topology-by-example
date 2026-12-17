---
name: Sum of three real lines
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [punctured-open-interval, real-line]
lean:
  type: (ℝ ⊕ ℝ) ⊕ ℝ
  module: TopologyByExample.Spaces.FiniteRealIntervalSums
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
forms:
  subject: the sum of three real lines
---
## Definition

The **sum of three real lines** is the topological disjoint sum $\mathbb{R} \sqcup \mathbb{R} \sqcup \mathbb{R}$ of three copies of the [real line](../real-line/index.md).

## Description

As a finite disjoint sum of real lines, the space is [completely metrizable](../../theorems/sum-completely-metrizable.md), [second countable](../../theorems/sum-second-countable.md), [$\sigma$-compact](../../theorems/sum-sigma-compact.md), and [locally injectively path connected](../../theorems/sum-locally-injectively-path-connected.md), while it is [not compact](../../theorems/sum-compact.md) and [not connected](../../theorems/sum-not-connected.md).

In the construction of [fourteen closure–complement sets](../../theorems/fourteen-closure-complement-sets.md) from a single subset $A \subseteq \mathbb{R}$, three of the resulting subspaces are homeomorphic to $\mathbb{R} \sqcup \mathbb{R} \sqcup \mathbb{R}$: the [interior $\operatorname{int}(A)$](results/interior.md), the [interior of the closure $\operatorname{int}(\overline{A})$](results/interior-closure.md), and the [complement $\mathbb{R} \setminus \overline{\operatorname{int}(A)}$](results/complement-closed-interior.md).
