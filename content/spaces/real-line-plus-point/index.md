---
name: "Real line with an isolated point"
aliases: [disjoint union of the reals and a point, sum of the real line and a point]
cross_ids:
  pi-base: S000198
construction:
  operator: sum
  args: [real-line, one-point-space]
lean:
  type: "ℝ ⊕ Unit"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle03
forms:
  subject: the real line with an isolated point
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) $\mathbb{R} \sqcup \{\ast\}$ of the
[real line](../real-line/index.md) and the [one-point space](../one-point-space/index.md): the
real line together with one further point $\ast$, which is isolated.

## Description

The space is [completely metrizable](../../theorems/sum-completely-metrizable.md) and
[locally path connected](../../theorems/sum-locally-path-connected.md), but
[not connected](../../theorems/sum-not-connected.md), the line and the point being disjoint
nonempty open sets. It is [not totally disconnected](../../theorems/sum-totally-disconnected.md)
either, since it contains a copy of the line. So a locally connected, completely metrizable
space need be neither connected nor totally disconnected.

The point $\ast$ is isolated, but the space is
[not scattered](../../theorems/sum-scattered.md), since the line has no isolated point. It is
[σ-compact](../../theorems/sum-sigma-compact.md) and
[weakly locally compact](../../theorems/sum-weakly-locally-compact.md) but
[not compact](../../theorems/sum-compact.md).
