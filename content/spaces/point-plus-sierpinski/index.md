---
name: "Sum of a point and the Sierpiński space"
aliases: [sum of a singleton and the Sierpinski space]
cross_ids:
  pi-base: S000188
construction:
  operator: sum
  args: [one-point-space, sierpinski-space]
lean:
  type: "Unit ⊕ Prop"
  module: TopologyByExample.Operators.Sum
forms:
  subject: the sum of a point and the Sierpiński space
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the
[one-point space](../one-point-space/index.md) $\{a\}$ and the
[Sierpiński space](../sierpinski-space/index.md) $\{0, 1\}$, in which $\{1\}$ is open and
$\{0\}$ is not. So it is the set $X = \{a, 0, 1\}$ whose open sets are $\emptyset$, $\{a\}$,
$\{1\}$, $\{a, 1\}$, $\{0, 1\}$ and $X$.

## Description

The space is [T₀](../../theorems/sum-t0.md) but [not T₁](../../theorems/sum-t1.md), since every
open set containing $0$ contains $1$. It is
[extremally disconnected](../../theorems/sum-extremally-disconnected.md): the closure of an open
set containing $1$ is that set with $0$ added, which is open, and the other open sets,
$\emptyset$ and $\{a\}$, are closed. It is
[not connected](../../theorems/sum-not-connected.md), its two summands being disjoint nonempty
open sets, and not discrete, since $\{0\}$ is not open. So a finite T₀ space can be extremally
disconnected without being connected or discrete. It is
[scattered](../../theorems/sum-scattered.md) and
[normal](../../theorems/sum-normal.md), but
[not semiregular](../../theorems/sum-semiregular.md). A set is *regular open* if it is the
interior of its closure. The closure of an open set containing $1$ contains $0$, so the
regular open sets containing $1$ are $\{0, 1\}$ and $X$, and neither lies inside the
neighbourhood $\{1\}$ of $1$.
