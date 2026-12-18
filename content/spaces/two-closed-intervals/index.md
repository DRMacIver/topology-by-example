---
name: Sum of two closed intervals
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [unit-interval, unit-interval]
lean:
  type: unitInterval ⊕ unitInterval
  module: TopologyByExample.Spaces.FiniteRealIntervalSums
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
forms:
  subject: the sum of two closed intervals
---
## Definition

The **sum of two closed intervals** is the topological disjoint sum $I \sqcup I$ of two copies of the [unit interval](../unit-interval/index.md) $I = [0, 1]$.

## Description

As a disjoint sum of two copies of $I$, the space is [compact](../../theorems/sum-compact.md), [completely metrizable](../../theorems/sum-completely-metrizable.md), [second countable](../../theorems/sum-second-countable.md), and [locally injectively path connected](../../theorems/sum-locally-injectively-path-connected.md), while it is [not connected](../../theorems/sum-not-connected.md).

In the construction of [fourteen closure–complement sets](../../theorems/fourteen-closure-complement-sets.md) from a single subset $A \subseteq \mathbb{R}$, the [closure of the interior $\overline{\operatorname{int}(A)}$](results/closure-interior.md) is homeomorphic to $I \sqcup I$.
