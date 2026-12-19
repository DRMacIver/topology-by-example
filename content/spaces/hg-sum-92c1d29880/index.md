---
name: 'Sum of two copies of the gap grid with finite deletions and the sum of the one-point space and the sum of finitely punctured tori'
aliases: []
construction:
  operator: sum
  args: [two-copies-of-cofinite-refinement-gap-grid, one-point-space-plus-punctured-tori]
forms:
  subject: 'the sum of two copies of the gap grid with finite deletions and the sum of the one-point space and the sum of finitely punctured tori'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y \sqcup Z$ of the following spaces.

- $X$ is [the disjoint sum of two copies of the gap grid with finite deletions](../two-copies-of-cofinite-refinement-gap-grid/index.md).
- $Y$ is [the one-point space](../one-point-space/index.md).
- $Z$ is [the sum of finitely punctured tori](../punctured-tori/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

Interchanging two copies in $X$ and fixing every other point gives a nonidentity
autohomeomorphism. Thus the [sum is not rigid](../../theorems/sum-not-rigid-clauses.md).
