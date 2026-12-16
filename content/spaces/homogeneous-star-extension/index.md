---
name: Uniquely homogeneous extension of four spaces
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RigidStarTree.Example.Space
  module: TopologyByExample.Spaces.General.Bundle31
forms:
  subject: the uniquely homogeneous extension of four spaces
---
## Definition

Let $X$ be the disjoint sum of the following four spaces.

* The [Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md)
* The [Hawaiian earring](../hawaiian-earring/index.md)
* The [integer-punctured plane](../integer-punctured-plane/index.md)
* The [real projective plane](../real-projective-plane/index.md)

Form the [uniquely homogeneous extension](../../theorems/uniquely-homogeneous-extension.md)
$E(X)$. Its stars are copies of the
[rigid hyperconnected block](../../theorems/rigid-cylinder-block.md)
obtained by adjoining $X\times\mathbb R$ to a core with a prescribed
sequence converging to each point of the cylinder.

## Description

This [uniquely homogeneous space](uniquely-homogeneous.md)
[contains a copy of $\beta\mathbb N$](contains-beta-nat.md).
It has [arbitrarily small essential loops](semilocally-simply-connected.md).
Its fundamental groups are [nonabelian](abelian-fundamental-group.md),
[infinitely generated](finitely-generated-fundamental-group.md)
and [have torsion](torsion-free-fundamental-group.md).
Higher homotopy [does not vanish](aspherical.md), and integral
homology [has torsion](torsion-free-homology.md).
