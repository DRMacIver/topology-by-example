---
name: 'Rigid dendrite sum with $n+2$ copies of each type $n$ $\sqcup$ cofinite-point extension of the Kannan–Rajagopalan–Hart space'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-growing, cofinite-point-kannan-rajagopalan-hart]
forms:
  subject: 'the sum of the sum with $n+2$ slots of the $n$-th type and the cofinite-point extension of the Kannan–Rajagopalan–Hart space'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the rigid dendrite sum with $n+2$ slots of the $n$-th type](../rigid-slots-growing/index.md).
- $Y$ is [the cofinite-point extension of the Kannan–Rajagopalan–Hart space](../cofinite-point-kannan-rajagopalan-hart/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group-false.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
