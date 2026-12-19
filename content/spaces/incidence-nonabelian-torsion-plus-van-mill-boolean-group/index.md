---
name: 'Incidence space of $S_3 \times \bigoplus_{n\in\mathbb{N}} C_2$ $\sqcup$ van Mill’s Boolean group'
aliases: []
construction:
  operator: sum
  args: [incidence-nonabelian-torsion, van-mill-boolean-group]
forms:
  subject: 'the sum of an incidence space of a nonabelian torsion group and van Mill’s Boolean group'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the incidence space of $S_3\times\bigoplus_{n\in\mathbb{N}} C_2$](../incidence-nonabelian-torsion/index.md).
- $Y$ is [van Mill’s Boolean group](../van-mill-boolean-group/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

Two [noncommuting autohomeomorphisms](../../families/incidence-spaces/values/not-abelian-homeomorphism-group.md) of $X$
extend by the identity on the complement. Thus the
[sum has a nonabelian homeomorphism group](../../theorems/sum-abelian-homeo-reflects.md).
