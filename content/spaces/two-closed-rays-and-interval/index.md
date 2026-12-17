---
name: Two closed rays and a closed interval
cross_ids:
  steen-seebach:
  - 32
forms:
  subject: the sum of two closed rays and a closed interval
construction: base
lean:
  type: TopologyByExample.ClosedRealRaySums.Space
  module: TopologyByExample.Spaces.ClosedRealRayProperties
references:
- source: steen-seebach-2e
  locator: Example 32, item 9, pp. 61–62, Figure 12
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.ClosedRealRaySums.nonempty_space
---
## Definition

The **sum of two closed rays and a closed interval** is the topological disjoint sum $[0, \infty) \sqcup I \sqcup [0, \infty)$, where $I = [0, 1]$ is the [unit interval](../unit-interval/index.md) and each copy of the closed ray $[0, \infty)$ carries the subspace topology from the [real line](../real-line/index.md).

## Description

The space is [metrizable](metrizable.md), [$\sigma$-locally compact](sigma-locally-compact.md), and [locally injectively path connected](locally-injectively-path-connected.md), and has [cardinality $\mathfrak{c}$](cardinality-c.md). It is [not compact](compact.md), [not connected](connected.md), and [not totally path disconnected](totally-path-disconnected.md).

In the construction of [fourteen closure–complement sets](../../theorems/fourteen-closure-complement-sets.md) from a single subset $A \subseteq \mathbb{R}$, the subspace [$\mathbb{R} \setminus \operatorname{int}(\overline{\operatorname{int}(A)})$](results/real-subset.md) is homeomorphic to this sum.
