---
name: Closed interval with two isolated points
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [unit-interval, finite-discrete]
lean:
  type: TopologyByExample.IntervalTwoPoints.Space
  module: TopologyByExample.Spaces.IntervalTwoPoints
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 8, p. 61'}
forms:
  subject: the closed interval with two isolated points
---
## Definition

The **closed interval with two isolated points** is the [disjoint sum](../../operators/sum.md) $I \sqcup \{p, q\}$ of the [unit interval](../unit-interval/index.md) $I = [0, 1]$ and the [two-point discrete space](../finite-discrete/index.md) $\{p, q\}$.

## Description

As the disjoint sum of two compact metrizable spaces, the space is [compact](../../theorems/sum-compact.md), [metrizable](../../theorems/sum-metrizable.md), and [locally injectively path connected](../../theorems/sum-locally-injectively-path-connected.md), but [not connected](../../theorems/sum-not-connected.md).

Its main interest here is as a subspace of the real line: both $A = \{0\} \cup [1, 2] \cup \{3\}$ and $B = [0, 1] \cup \{2, 3\}$ are [homeomorphic to this space and hence to each other](results/two-arrangements.md), yet [no homeomorphism of $\mathbb{R}$ maps $A$ onto $B$](results/no-ambient-homeomorphism.md). Thus two homeomorphic subspaces of $\mathbb{R}$ need not be ambiently homeomorphic.
