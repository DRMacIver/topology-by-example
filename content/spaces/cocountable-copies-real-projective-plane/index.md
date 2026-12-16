---
name: Cocountable copies of the real projective plane
construction:
  operator: cocountable-copies
  args: [real-projective-plane]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CocountableCopies (TopologyByExample.RealProjectivePlane)
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle09
forms:
  subject: the space of cocountable copies of the real projective plane
---
## Definition

Form the space of [cocountable copies](../../operators/cocountable-copies.md)
of the [real projective plane](../real-projective-plane/index.md), with one central copy and
one outer copy for each real number.

## Description

The real projective plane has [torsion in its fundamental group](../real-projective-plane/torsion-free-fundamental-group.md).
At some central point, every neighbourhood therefore contains a loop
which is essential in the whole space, so
[semilocal simple connectivity fails](../../theorems/cocountable-copies-semilocally-simply-connected.md).
The plane is [rationally acyclic](../real-projective-plane/rationally-acyclic.md)
and has [finite fundamental group](../real-projective-plane/finite-fundamental-group.md).
Both [rational acyclicity](../../theorems/cocountable-copies-rationally-acyclic.md)
and [finiteness of fundamental groups](../../theorems/cocountable-copies-finite-fundamental-group.md)
persist.

The [fixed-point property of the plane](../real-projective-plane/fixed-point-property.md)
[passes to this space](../../theorems/cocountable-copies-fixed-point-property.md)
since the plane is separable and Hausdorff.
