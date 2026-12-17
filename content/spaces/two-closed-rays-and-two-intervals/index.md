---
name: Two closed rays and two closed intervals
cross_ids:
  steen-seebach:
  - 32
forms:
  subject: the sum of two closed rays and two closed intervals
construction:
  operator: sum
  args:
  - two-closed-rays-and-interval
  - unit-interval
lean:
  type: TopologyByExample.ClosedRealRaySums.Space ⊕ unitInterval
  module: TopologyByExample.Spaces.ClosedRealRayProperties
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
---
## Definition

The **sum of two closed rays and two closed intervals** is the topological disjoint sum $([0, \infty) \sqcup I \sqcup [0, \infty)) \sqcup I$ of the [sum of two closed rays and a closed interval](../two-closed-rays-and-interval/index.md) and a copy of the [unit interval](../unit-interval/index.md) $I = [0, 1]$, where each closed ray $[0, \infty)$ carries the subspace topology from the [real line](../real-line/index.md).

## Description

As a disjoint sum of the [sum of two closed rays and a closed interval](../two-closed-rays-and-interval/index.md) and the [unit interval](../unit-interval/index.md), the space is [completely metrizable](../../theorems/sum-completely-metrizable.md), [second countable](../../theorems/sum-second-countable.md), [$\sigma$-compact](../../theorems/sum-sigma-compact.md), and [locally injectively path connected](../../theorems/sum-locally-injectively-path-connected.md), while it is [not compact](../../theorems/sum-compact.md) and [not connected](../../theorems/sum-not-connected.md).

In the construction of [fourteen closure–complement sets](../../theorems/fourteen-closure-complement-sets.md) from a single subset $A \subseteq \mathbb{R}$, the subspace [$\mathbb{R} \setminus \operatorname{int}(\overline{A})$](results/real-subset.md) is homeomorphic to this sum.
