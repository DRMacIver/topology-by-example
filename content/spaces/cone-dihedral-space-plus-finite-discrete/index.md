---
name: 'Sum of the cone-dihedral space and the finite discrete space with at least two points'
aliases: []
construction:
  operator: sum
  args: [cone-dihedral-space, finite-discrete]
forms:
  subject: 'the sum of the cone-dihedral space and the finite discrete space with at least two points'
---
## Definition

Let $X$ be [the cone-dihedral space](../cone-dihedral-space/index.md) and let $Y$ be [the two-point discrete space $\{0,1\}$](../finite-discrete/index.md).
In the [disjoint sum](../../operators/sum.md) $X \sqcup Y$, a set is open exactly when its intersections with $X$ and $Y$ are open in their respective spaces.

## Description

Both summands are nonempty, so the sum is [disconnected](../../theorems/sum-not-connected.md). The homeomorphism group of $X$ [has an element of infinite order](../cone-dihedral-space/torsion-homeomorphism-group.md). It [embeds in the homeomorphism group of the sum](../../theorems/sum-torsion-homeo-reflects.md) by extending each map by the identity on the other summand.
