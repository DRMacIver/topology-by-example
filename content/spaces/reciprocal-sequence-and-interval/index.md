---
name: Reciprocal sequence with a closed interval
cross_ids:
  steen-seebach: [32]
construction:
  operator: sum
  args: [discrete-naturals, unit-interval]
lean:
  type: ℕ ⊕ unitInterval
  module: TopologyByExample.Theorems.ReciprocalSubsets
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
forms:
  subject: the reciprocal sequence with a closed interval
---
## Definition

The space is the subspace
$$\{1/n : n \ge 1\} \cup [2, 3]$$
of the [real line](../real-line/index.md). It is
[homeomorphic to the disjoint sum of a countably infinite discrete space and a closed interval](results/separated-sum.md).

## Description

Because the space is the disjoint sum of the
[countably infinite discrete space](../discrete-naturals/index.md) and the
[closed unit interval](../unit-interval/index.md), it is
[completely metrizable](../../theorems/sum-completely-metrizable.md),
[σ-compact](../../theorems/sum-sigma-compact.md),
[weakly locally compact](../../theorems/sum-weakly-locally-compact.md) and
[locally injectively path connected](../../theorems/sum-locally-injectively-path-connected.md), while it
is [not compact](../../theorems/sum-compact.md),
[not connected](../../theorems/sum-not-connected.md) and
[not totally disconnected](../../theorems/sum-totally-disconnected.md). As a
subset of $\mathbb{R}$, it also gives an example of
[infinite accumulation without condensation](results/accumulation.md) at $0$.
