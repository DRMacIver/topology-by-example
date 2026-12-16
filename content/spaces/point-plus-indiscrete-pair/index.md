---
name: "Sum of a point and the two-point indiscrete space"
aliases: [sum of a singleton and the two-point indiscrete space]
cross_ids:
  pi-base: S000164
construction:
  operator: sum
  args: [one-point-space, indiscrete-pair]
lean:
  type: "Unit ⊕ WithTopology Bool ⊤"
  module: TopologyByExample.Spaces.General.Bundle07
forms:
  subject: the sum of a point and the two-point indiscrete space
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the
[one-point space](../one-point-space/index.md) $\{a\}$ and the
[two-point indiscrete space](../indiscrete-pair/index.md) $\{b, c\}$. So it is the set
$X = \{a, b, c\}$ whose open sets are $\emptyset$, $\{a\}$, $\{b, c\}$ and $X$.

## Description

Every open set of $X$ is also closed. So the space is
[zero-dimensional](../../theorems/sum-zero-dimensional.md),
[perfectly normal](../../theorems/sum-perfectly-normal.md) and
[extremally disconnected](../../theorems/sum-extremally-disconnected.md), the closure of every
open set being that set itself. It is nevertheless [not T₀](../../theorems/sum-t0.md), since $b$
and $c$ have the same neighbourhoods, and so it is not discrete. A finite space can therefore be
extremally disconnected and zero-dimensional without being discrete, once T₀ is dropped.

It is [not connected](../../theorems/sum-not-connected.md), its two summands being disjoint
nonempty open sets, and [not scattered](../../theorems/sum-scattered.md), since the nonempty
subset $\{b, c\}$ has no isolated point, although $a$ is an isolated point of $X$. Identifying
$b$ with $c$ gives the two-point discrete space:
[the Kolmogorov quotient is discrete](results/kolmogorov-quotient.md).

The [sum of two two-point indiscrete spaces](../two-indiscrete-pairs/index.md) has the same
separation, compactness and connectedness properties, but no isolated point.
