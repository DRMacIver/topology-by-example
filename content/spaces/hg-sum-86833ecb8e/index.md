---
name: 'Three copies of the rigid dendrite of type $0$ $\sqcup$ two copies of the rigid continuum cube $\sqcup$ root component of the nonseparable rigid CW complex'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-three-plus-two-copies-of-rigid-continuum-cube, nonseparable-rigid-cw-complex-component]
forms:
  subject: 'the sum of the sum of the sum with three slots of one type and two copies of the rigid continuum cube and the component of the nonseparable rigid CW complex'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the rigid dendrite sum with three slots of type $0$ and no other slots](../rigid-slots-three/index.md).
- $Y$ is [the disjoint sum of two copies of the rigid continuum cube](../two-copies-of-rigid-continuum-cube/index.md).
- $Z$ is [the component of the nonseparable rigid CW complex](../nonseparable-rigid-cw-complex-component/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

Two [noncommuting autohomeomorphisms](../../families/rigid-slot-sums/values/abelian-homeomorphism-group-false.md) of $X$
extend by the identity on the complement. Thus the
[sum has a nonabelian homeomorphism group](../../theorems/sum-abelian-homeo-reflects.md).
