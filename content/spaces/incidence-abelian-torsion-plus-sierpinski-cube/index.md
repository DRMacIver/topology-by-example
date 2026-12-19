---
name: 'Sum of an incidence space of a non-Boolean abelian torsion group and the Sierpiński cube'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-torsion, sierpinski-cube]
forms:
  subject: 'the sum of an incidence space of a non-Boolean abelian torsion group and the Sierpiński cube'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../incidence-abelian-torsion/index.md).
- $Y$ is [the Sierpiński cube](../sierpinski-cube/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

Two [noncommuting autohomeomorphisms](../sierpinski-cube/abelian-homeomorphism-group.md) of $Y$
extend by the identity on the complement. Thus the
[sum has a nonabelian homeomorphism group](../../theorems/sum-abelian-homeo-reflects.md).
