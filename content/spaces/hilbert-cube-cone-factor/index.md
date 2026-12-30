---
name: The cone on the product of the Higman order complex and the Hilbert cube
aliases: [A nonhomogeneous square root of the Hilbert cube]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.ConeSquare.Higman.vertex⟩"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ConeSquare.Higman.nontrivial}
lean:
  type: TopologyByExample.ConeSquare.Higman.Space
  module: TopologyByExample.Spaces.ConeSquare.Profile
forms:
  subject: the cone on the product of the Higman order complex and the Hilbert cube
---
## Definition

Let $K$ be the [acyclic order complex with Higman fundamental group](../higman-order-complex/index.md)
and $Q$ the [Hilbert cube](../hilbert-cube/index.md). Write $I=[0,1]$.
Take the cone
$$
X=C(K\times Q)=(I\times K\times Q)/(\{0\}\times K\times Q).
$$
All points at height zero become a single vertex $v$. At height
$t>0$ a point $[t,k,q]$ retains both $k\in K$ and $q\in Q$.

## Description

This [compact](compact.md) [metrizable](metrizable.md) space is
[not homogeneous](homogeneous.md), yet
[its square is homeomorphic to the Hilbert cube](results/hilbert-cube-square.md).
There are [exactly two homeomorphism orbits](results/two-orbits.md),
the vertex and its complement. Deleting $v$ leaves a copy of $K$ as a
retract. Deleting a point at height one leaves a contractible space.
[No point is a cut point](has-cut-point.md), and the cone is
[locally contractible](locally-contractible.md). In the square of the cone
on $K$ alone, the pair of vertices
[can be avoided by arbitrarily small changes of the identity](../../theorems/hilbert-cube-order-complex-square.md),
because [the join of two copies of $K$ is contractible](../../theorems/order-complex-acyclic-join.md).

[Every higher finite power](results/higher-powers.md) and
[the countable power](results/countable-power.md) are also Hilbert cubes.
