---
name: Connected sums of small cover powers with manifolds of face pairs
parameters: 'a nonnegative integer $r$'
conditions: []
lean:
  binders: '(r : ℕ)'
  space: TopologyByExample.BlowUp.CoverExample.Space r
  module: TopologyByExample.Spaces.BlowUp.BlowCoverExample
forms:
  subject: a connected sum of a small cover power with a manifold of face pairs
---
## Definition

Let $U$ be the [rationally acyclic small cover](../../spaces/rationally-acyclic-small-cover/index.md).
Let $D$ be the [order for the suspended projective plane](../manifold-products/index.md).
It has $33$ elements, the $6$ vertices, $15$ edges and $10$ triangles
of the triangulated plane and the two points below all the faces.

Put $k=r+9$ and $d=4k$. Enlarge $D$ to a set of $d+3$ labels
by adjoining unused labels and form the
[manifold $M$ of disjoint face pairs](../order-complex-blow-ups/index.md).
The choice $k\ge9$ ensures that $d>\#D$.

In $U$ mark the orbit of the cube with coordinates in
$\{1,2,5,6\}$ free and all others equal to one. Form the
[connected sum](../../theorems/face-pair-sum-retraction.md)
$$
C_r=U^k\mathbin{\#}M
$$
using the product of the marked cubes and a top simplex of $M$.
Choose the characteristic disks so that the all-ones direction
maps to a vertex on each side, and use that direction for the
joining edge.

## Description

Each $C_r$ is a [compact](values/compact.md)
[connected](values/connected.md) [homogeneous](values/homogeneous.md)
[manifold](values/manifold.md) with a [finite cell structure](values/cw.md).
It is [rationally acyclic](values/rational.md), so
[every continuous self-map fixes a point](values/fixed.md).
Its [fundamental group](results/fundamental-group.md) is
[torsion-free](values/torsion-free.md), while its
[integral homology has torsion](values/torsion.md).

A simply connected retract with nonzero second homology
[obstructs asphericity](values/not-aspherical.md).
The [homotopy type determines $r$](results/parameter.md).
