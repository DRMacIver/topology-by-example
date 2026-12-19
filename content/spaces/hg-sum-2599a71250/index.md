---
name: 'One-point compactification of a rigid dendrite sum with $n+2$ copies of each type $n$ $\sqcup$ four-point crown $\sqcup$ two copies of the large rigid dyadic continuum'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-growing-compactified-plus-c, two-copies-of-large-rigid-dyadic-continuum]
forms:
  subject: 'the sum of the sum of the compactified sum with $n+2$ slots of the $n$-th type and the four-point crown and two copies of the large rigid dyadic continuum'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the one-point compactification of the rigid dendrite sum with $n+2$ slots of the $n$-th type](../rigid-slots-growing-compactified/index.md).
- $Y$ is [the four-point crown](../four-point-crown/index.md).
- $Z$ is [the disjoint sum of two copies of the large rigid dyadic continuum](../two-copies-of-large-rigid-dyadic-continuum/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/rigid-slot-compactifications/values/torsion-homeomorphism-group-false.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
