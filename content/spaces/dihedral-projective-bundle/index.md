---
name: Bundle over the real projective plane with dihedral fundamental group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWDihedral.pathConnected, lean_proof: "TopologyByExample.CWDihedral.pathConnected.nonempty"}
lean:
  type: TopologyByExample.CWDihedral.B
  module: TopologyByExample.Spaces.CWDihedralProducts
forms:
  subject: the bundle over the real projective plane with dihedral fundamental group
---
## Definition

Let $R$ denote the [real projective plane](../real-projective-plane/index.md).
Give $S^2\times R\times R$ the product topology and take the quotient
$B$ by the involution
$$
(x,a,b)\longmapsto(-x,b,a).
$$
Projection to the line through $x$ makes $B$ a bundle over $R$ with
fibre $R\times R$. Choosing a lift of the base coordinate to the
[two-sphere](../sphere/index.md) locally orders the two fibre coordinates.

## Description

This [homogeneous](homogeneous.md) six-dimensional manifold has
[dihedral fundamental group of order eight](finite-fundamental-group.md).
Its [rational homology](rationally-acyclic.md) agrees with that of a point,
while its [first integral homology](trivial-first-homology.md) contains
an element of order two.
