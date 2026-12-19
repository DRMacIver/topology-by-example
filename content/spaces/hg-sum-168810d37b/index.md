---
name: 'Gap grid with finite deletions $\sqcup$ rigid dendrite sum with two copies of each type $\sqcup$ two copies of the large rigid dyadic continuum'
aliases: []
construction:
  operator: sum
  args: [cofinite-refinement-gap-grid, rigid-slots-two-each-plus-two-copies-of-large-rigid-dyadic-continuum]
forms:
  subject: 'the sum of the gap grid with finite deletions and the sum of the sum with two slots of each type and two copies of the large rigid dyadic continuum'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the gap grid with finite deletions](../cofinite-refinement-gap-grid/index.md).
- $Y$ is [the rigid dendrite sum with two slots of each type](../rigid-slots-two-each/index.md).
- $Z$ is [the disjoint sum of two copies of the large rigid dyadic continuum](../two-copies-of-large-rigid-dyadic-continuum/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

[Uncountably many distinct autohomeomorphisms](../../families/rigid-slot-sums/values/countable-homeomorphism-group-false.md) of $Y$
extend by the identity on the complement. Thus the
[sum has uncountably many autohomeomorphisms](../../theorems/sum-countable-homeo-reflects.md).
