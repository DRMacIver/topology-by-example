---
name: 'Euclidean plane $\sqcup$ free ultrafilter topology on $\mathbb{N}$'
aliases: []
construction:
  operator: sum
  args: [plane, free-ultrafilter-topology]
forms:
  subject: 'the sum of the Euclidean plane and the free ultrafilter topology'
---
## Definition

Take the [disjoint sum](../../operators/sum.md) $X \sqcup Y$ of the following spaces.

- $X$ is [the Euclidean plane](../plane/index.md).
- $Y$ is [$\mathbb{N}$ with the free ultrafilter topology](../free-ultrafilter-topology/index.md).

A set is open exactly when its intersection with each summand is open in that summand.

## Description

An [autohomeomorphism of infinite order](../free-ultrafilter-topology/torsion-homeomorphism-group.md) of $Y$
extends by the identity on the complement. Thus the
[sum has an autohomeomorphism of infinite order](../../theorems/sum-torsion-homeo-reflects.md).
