---
name: 'Sum of the closed unit square and the cone-dihedral space'
aliases: []
construction:
  operator: sum
  args: [closed-square, cone-dihedral-space]
forms:
  subject: 'the sum of the closed unit square and the cone-dihedral space'
---
## Definition

Let $X$ be [the closed unit square](../closed-square/index.md) and let $Y$ be [the cone-dihedral space](../cone-dihedral-space/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md). The homeomorphism group of $Y$ [has an element of infinite order](../cone-dihedral-space/torsion-homeomorphism-group.md). It [embeds in the homeomorphism group of the sum](../../theorems/sum-torsion-homeo-reflects.md) by extending each map by the identity on the other summand.
