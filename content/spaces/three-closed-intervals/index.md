---
name: Sum of three closed intervals
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [two-closed-intervals, unit-interval]
lean:
  type: (unitInterval ⊕ unitInterval) ⊕ unitInterval
  module: TopologyByExample.Spaces.FiniteRealIntervalSums
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
forms:
  subject: the sum of three closed intervals
---
## Definition

The **sum of three closed intervals** is the [disjoint sum](../../operators/sum.md) $(I \sqcup I) \sqcup I$ of the [sum of two closed intervals](../two-closed-intervals/index.md) and the [unit interval](../unit-interval/index.md) $I = [0, 1]$.

## Description

As a finite disjoint sum of copies of $I$, the space is [compact](../../theorems/sum-compact.md), [completely metrizable](../../theorems/sum-completely-metrizable.md), [second countable](../../theorems/sum-second-countable.md) and [locally injectively path connected](../../theorems/sum-locally-injectively-path-connected.md), while it is [not connected](../../theorems/sum-not-connected.md) and [not zero-dimensional](../../theorems/sum-zero-dimensional.md).

In the construction of [fourteen distinct closure–complement sets](../../theorems/fourteen-closure-complement-sets.md) from a single subset $A \subseteq \mathbb{R}$, the [closure of the interior of the closure $\overline{\operatorname{int}(\overline{A})}$](results/closure-interior-closure.md) equals $[2, 4] \cup [5, 6] \cup [7, 8]$ and is homeomorphic to $(I \sqcup I) \sqcup I$.
