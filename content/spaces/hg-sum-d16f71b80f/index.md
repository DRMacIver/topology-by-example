---
name: 'Sum of an incidence space of an abelian group with an element of infinite order and the sum of the compactified sum with three slots of the first type and one of each other type and the large rigid dyadic continuum'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-nontorsion, rigid-slots-three-then-one-compactified-plus-e]
forms:
  subject: 'the sum of an incidence space of an abelian group with an element of infinite order and the sum of the compactified sum with three slots of the first type and one of each other type and the large rigid dyadic continuum'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the incidence space of $\mathbb{Z}$](../incidence-abelian-nontorsion/index.md).
- $Y$ is [the one-point compactification of the rigid dendrite sum with three slots of type $0$ and one of each other type](../rigid-slots-three-then-one-compactified/index.md).
- $Z$ is [the large rigid dyadic continuum](../large-rigid-dyadic-continuum/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../../families/incidence-spaces/values/not-torsion-homeomorphism-group.md) of $X$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
