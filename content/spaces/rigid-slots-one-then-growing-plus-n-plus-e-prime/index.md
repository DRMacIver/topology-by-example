---
name: 'Rigid dendrite sum with one copy of type $0$ and $n+2$ copies of type $n$ for $n \ge 1$ $\sqcup$ cofinite-point extension of the Kannan–Rajagopalan–Hart space $\sqcup$ root component of the nonseparable rigid CW complex'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-one-then-growing-plus-n, nonseparable-rigid-cw-complex-component]
forms:
  subject: 'the sum of the sum with one slot of the first type and $n+2$ of the $n$-th type for $n \ge 1$ plus the cofinite-point extension of the Kannan–Rajagopalan–Hart space and the nonseparable rigid CW-complex component'
---
## Definition

Let $X$ be the [sum of rigid dendrites](../rigid-slots-one-then-growing/index.md) with one copy of type $0$ and $n+2$ copies of type $n$ for $n \ge 1$.
Form the [disjoint sum](../../operators/sum.md) of $X$, the [cofinite-point extension of the Kannan–Rajagopalan–Hart space](../cofinite-point-kannan-rajagopalan-hart/index.md) and the [component of the nonseparable rigid CW complex](../nonseparable-rigid-cw-complex-component/index.md).

## Description

The homeomorphism group of $X$ [contains an element of infinite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group-false.md). [Extending by the identity](../../theorems/sum-torsion-homeo-reflects.md) on the complement of $X$ gives the same conclusion for the whole sum.
The CW complex component is [not separable](../nonseparable-rigid-cw-complex-component/separable.md), so [neither is the sum](../../theorems/sum-separable.md).
