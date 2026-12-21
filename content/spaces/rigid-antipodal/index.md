---
name: Rigid extension of the antipodal quotient of nonzero real sequences
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidAntipodal.Space
  module: TopologyByExample.Spaces.RigidAntipodal
forms:
  subject: the rigid extension of the antipodal quotient of nonzero real sequences
---
## Definition

Apply the [rigid extension construction](../../theorems/rigid-retraction.md)
to the [antipodal quotient of nonzero real sequences](../antipodal-sequences/index.md).
Fix a sequence $(d_n)_{n\geq 0}$ with dense range in the quotient.
Above each $d_n$ place a separate chain of $n+1$ new points.
An open set has open trace on the quotient, meets each chain in a
final segment, possibly empty, and contains the whole $n$th chain
whenever it contains $d_n$.

## Description

The extension is [rigid](rigid.md) and [aspherical](aspherical.md),
yet its fundamental group [has torsion](torsion-free-fundamental-group.md).
