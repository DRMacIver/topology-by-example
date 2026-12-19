---
name: 'Sum of an incidence space of a non-Boolean abelian torsion group and the Hausdorff torsion non-compact-open space'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-torsion, t2-torsion-non-compact-open-space]
forms:
  subject: 'the sum of an incidence space of a non-Boolean abelian torsion group and the Hausdorff torsion non-compact-open space'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../incidence-abelian-torsion/index.md).
- $Y$ is [the Hausdorff torsion non-compact-open space](../t2-torsion-non-compact-open-space/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

Two [noncommuting autohomeomorphisms](../t2-torsion-non-compact-open-space/abelian-homeomorphism-group.md) of $Y$
extend by the identity on the complement. Thus the
[sum has a nonabelian homeomorphism group](../../theorems/sum-abelian-homeo-reflects.md).
