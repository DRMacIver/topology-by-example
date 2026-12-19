---
name: 'Sum of an incidence space of a non-Boolean abelian torsion group and the sum of the doubled Hausdorff torsion non-compact-open space and two copies of the large rigid dyadic continuum'
aliases: []
construction:
  operator: sum
  args: [incidence-abelian-torsion, hg-sum-826f901500]
forms:
  subject: 'the sum of an incidence space of a non-Boolean abelian torsion group and the sum of the doubled Hausdorff torsion non-compact-open space and two copies of the large rigid dyadic continuum'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the incidence space of $\bigoplus_{n\in\mathbb{N}} C_3$](../incidence-abelian-torsion/index.md).
- $Y$ is [the doubled Hausdorff torsion non-compact-open space](../t2-torsion-non-compact-open-double/index.md).
- $Z$ is [the disjoint sum of two copies of the large rigid dyadic continuum](../two-copies-of-large-rigid-dyadic-continuum/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

Interchanging two copies in $Z$ and fixing every other point gives a nonidentity
autohomeomorphism. Thus the [sum is not rigid](../../theorems/sum-not-rigid-clauses.md).
