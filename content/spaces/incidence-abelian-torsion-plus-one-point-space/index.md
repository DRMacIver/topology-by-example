---
name: 'Sum of an incidence space of a non-Boolean abelian torsion group and the one-point space'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-torsion, one-point-space]
forms:
  subject: 'the sum of an incidence space of a non-Boolean abelian torsion group and the one-point space'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../incidence-abelian-torsion/index.md).
- $Y$ is [the one-point space](../one-point-space/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

The unique point of $Y$ is isolated, since each [summand is open](../../operators/sum.md).
