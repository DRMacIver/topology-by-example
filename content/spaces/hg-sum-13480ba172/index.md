---
name: 'Sum of two copies of an incidence space of a non-Boolean abelian torsion group and the sum of the one-point space and van Mill’s Boolean group'
aliases: []
construction:
  operator: sum
  args: [two-copies-of-incidence-abelian-torsion, one-point-space-plus-van-mill-boolean-group]
forms:
  subject: 'the sum of two copies of an incidence space of a non-Boolean abelian torsion group and the sum of the one-point space and van Mill’s Boolean group'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the disjoint sum of two copies of the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../two-copies-of-incidence-abelian-torsion/index.md).
- $Y$ is [the one-point space](../one-point-space/index.md).
- $Z$ is [van Mill’s Boolean group](../van-mill-boolean-group/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

Interchanging two copies in $X$ and fixing every other point gives a nonidentity
autohomeomorphism. Thus the [sum is not rigid](../../theorems/sum-not-rigid-clauses.md).
