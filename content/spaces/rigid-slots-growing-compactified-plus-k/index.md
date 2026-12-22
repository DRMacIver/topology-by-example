---
name: 'One-point compactification of a rigid dendrite sum with $n+2$ copies of each type $n$ $\sqcup$ rigid continuum cube'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-growing-compactified, rigid-continuum-cube]
forms:
  subject: 'the sum of the compactified sum with $n+2$ slots of the $n$-th type and the rigid continuum cube'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the one-point compactification of the rigid dendrite sum with $n+2$ slots of the $n$-th type](../rigid-slots-growing-compactified/index.md).
- $Y$ is [the rigid continuum cube](../rigid-continuum-cube/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/rigid-slot-compactifications/values/torsion-homeomorphism-group-false.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
