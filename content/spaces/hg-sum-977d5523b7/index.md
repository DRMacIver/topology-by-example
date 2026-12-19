---
name: 'Rigid dendrite sum with one copy of type $0$ and $n+2$ copies of type $n$ for $n \ge 1$ $\sqcup$ two copies of the cofinite-point extension of the Kannan–Rajagopalan–Hart space'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-one-then-growing, two-copies-of-cofinite-point-kannan-rajagopalan-hart]
forms:
  subject: 'the sum of the sum with one slot of the first type and $n+2$ of the $n$-th type for $n \ge 1$ and two copies of the cofinite-point extension of the Kannan–Rajagopalan–Hart space'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the rigid dendrite sum with one slot of type $0$ and $n+2$ of the $n$-th type for $n \ge 1$](../rigid-slots-one-then-growing/index.md).
- $Y$ is [the disjoint sum of two copies of the cofinite-point extension of the Kannan–Rajagopalan–Hart space](../two-copies-of-cofinite-point-kannan-rajagopalan-hart/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group-false.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
