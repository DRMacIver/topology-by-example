---
name: Twisted two-sphere bundle over a circle
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWTwisted.pathConnected, lean_proof: "TopologyByExample.CWTwisted.pathConnected.nonempty"}
lean:
  type: TopologyByExample.CWTwisted.B
  module: TopologyByExample.Spaces.CWTwisted
forms:
  subject: the twisted two-sphere bundle over a circle
---
## Definition

On the product of the [circle](../circle/index.md) and the
[two-sphere](../sphere/index.md), identify $(z,x)$ with $(-z,-x)$.
Give the resulting space $T$ the quotient topology.

The map $[z,x]\mapsto z^2$ projects onto a circle. A continuous choice
of square root on an open arc identifies the inverse image of that arc
with its product with $S^2$. Going round the circle once changes the
choice of square root and applies the antipodal map to the sphere.

## Description

This [homogeneous](homogeneous.md) three-manifold has
[infinite cyclic fundamental group](abelian-fundamental-group.md)
and [torsion in integral homology](torsion-free-homology.md).
The action of the deck group on the second homology of the universal
cover prevents an [H-space structure](h-space.md).
