---
name: Marked Balogh fan plus a figure-eight and a circle times the continuum cube
construction:
  operator: sum
  args: [marked-balogh-fan-plus-figure-eight, circle-times-continuum-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.Alpha.Transversal.CubeExamples.DowkerSum
  module: TopologyByExample.Spaces.TransversalDowker
forms:
  subject: the sum of the marked Balogh fan, a figure-eight and the product of the circle and the continuum cube
---
## Definition

Let $B$ be the [marked Balogh fan plus a figure-eight](../marked-balogh-fan-plus-figure-eight/index.md)
and let $P$ be the [product of the circle and the continuum cube](../circle-times-continuum-cube/index.md).
Take the [disjoint sum](../../operators/sum.md) $B\sqcup P$.

## Description

The summand $B$ is [a Dowker space](../marked-balogh-fan-plus-figure-eight/index.md),
so it is normal Hausdorff and fails countable paracompactness.
The summand $P$ is [compact Hausdorff](../circle-times-continuum-cube/index.md),
hence [normal](../../theorems/compact-t2-implies-normal.md).
The sum is therefore [normal](../../theorems/sum-normal.md) and
[Hausdorff](../../theorems/sum-t2.md). It fails countable paracompactness
since [that property would pass to $B$](../../theorems/sum-countably-paracompact.md).
Thus the sum is a [Dowker space](../../theorems/normal-hausdorff-not-countably-paracompact-implies-dowker.md).

The Euler characteristics of the fan and the figure-eight
[cancel in $B$](../marked-balogh-fan-plus-figure-eight/euler-characteristic-zero.md).
Since [$P$ also has Euler characteristic zero](../circle-times-continuum-cube/index.md),
[the sum does too](../../theorems/sum-euler-characteristic-zero.md).
The failures of both transversal dichotomies in $P$ persist in the sum,
by the criteria for the [full](../../theorems/sum-full-transversal-dichotomy.md)
and [partial](../../theorems/sum-partial-transversal-dichotomy.md)
dichotomies.
