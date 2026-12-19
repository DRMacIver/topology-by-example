---
name: 'One-point compactification of a rigid dendrite sum with three copies of each type $\sqcup$ two copies of the rigid continuum cube $\sqcup$ root component of the nonseparable rigid CW complex'
aliases: []
construction:
  operator: sum
  args: [hg-sum-6252dcb710, nonseparable-rigid-cw-complex-component]
forms:
  subject: 'the sum of the sum of the compactified sum with three slots of each type and two copies of the rigid continuum cube and the component of the nonseparable rigid CW complex'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the one-point compactification of the rigid dendrite sum with three slots of each type](../rigid-slots-three-each-compactified/index.md).
- $Y$ is [the disjoint sum of two copies of the rigid continuum cube](../two-copies-of-rigid-continuum-cube/index.md).
- $Z$ is [the component of the nonseparable rigid CW complex](../nonseparable-rigid-cw-complex-component/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

Two [noncommuting autohomeomorphisms](../../families/rigid-slot-compactifications/values/abelian-homeomorphism-group-false.md) of $X$
extend by the identity on the complement. Thus the
[sum has a nonabelian homeomorphism group](../../theorems/sum-abelian-homeo-reflects.md).
