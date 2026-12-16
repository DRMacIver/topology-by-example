---
name: "Sum of two two-point indiscrete spaces"
aliases: [sum of a pair of two-point indiscrete spaces]
cross_ids:
  pi-base: S000184
construction:
  operator: sum
  args: [indiscrete-pair, indiscrete-pair]
lean:
  type: "WithTopology Bool ⊤ ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.General.Bundle07
forms:
  subject: the sum of two two-point indiscrete spaces
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of two copies $\{0, 1\}$ and $\{2, 3\}$
of the [two-point indiscrete space](../indiscrete-pair/index.md). So it is the set
$X = \{0, 1, 2, 3\}$ whose open sets are $\emptyset$, $\{0, 1\}$, $\{2, 3\}$ and $X$: the
partition topology of the partition of $X$ into $\{0, 1\}$ and $\{2, 3\}$.

## Description

Every open set of $X$ is also closed. So the space is
[zero-dimensional](../../theorems/sum-zero-dimensional.md),
[perfectly normal](../../theorems/sum-perfectly-normal.md) and
[extremally disconnected](../../theorems/sum-extremally-disconnected.md), but
[not T₀](../../theorems/sum-t0.md), since the two points of each part have the same
neighbourhoods. It is [not connected](../../theorems/sum-not-connected.md), the two parts being
disjoint nonempty open sets, and [not scattered](../../theorems/sum-scattered.md): no point of
$X$ is isolated. Identifying the two points of each part gives the two-point discrete space:
[the Kolmogorov quotient is discrete](results/kolmogorov-quotient.md).

The space has the same separation, compactness and connectedness properties as the
[sum of a point and the two-point indiscrete space](../point-plus-indiscrete-pair/index.md),
which differs from it in having an isolated point. It is a finite counterpart of the
[odd–even topology](../odd-even/index.md), whose open sets are the unions of the pairs
$\{2k, 2k + 1\}$.
