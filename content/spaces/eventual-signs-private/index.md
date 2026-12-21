---
name: Private extension of the eventually constant signs
construction:
  operator: private-extension
  args: [eventual-signs]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.EventualSigns.privateNonempty}
lean:
  type: TopologyByExample.PrivateExtension TopologyByExample.EventualSigns.Space
  module: TopologyByExample.Spaces.EventualPrivate
forms:
  subject: the private extension of the eventually constant signs
---
## Definition

Take the [private extension](../../operators/private-extension.md) of
the space $X$ of [eventually constant signs](../eventual-signs/index.md).
Adjoin two isolated points to each $x\in X$. A basic neighbourhood of
$x$ consists of a neighbourhood in $X$ together with both isolated
points attached to each of its members.

## Description

The [homogeneity of $X$](../eventual-signs/homogeneous.md) gives
[finitely many homeomorphism orbits](../../theorems/private-extension-finitely-many-orbits.md).
The [compact-open topology](compact-open-homeo-group.md) makes the
homeomorphisms a topological group. The extension preserves both
[asphericity](../../theorems/private-extension-aspherical.md)
and the [torsion in the fundamental group](../../theorems/private-extension-torsion-free-fundamental-group.md)
of the [original space](../eventual-signs/results/fundamental-group.md).
