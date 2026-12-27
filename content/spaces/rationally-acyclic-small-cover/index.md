---
name: Rationally acyclic small cover
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CubeManifold.small_nonempty}
lean:
  type: TopologyByExample.CubeManifold.Small
  module: TopologyByExample.Spaces.SmallCover.Profiles
forms:
  subject: the rationally acyclic small cover
---
## Definition

Start with the graph consisting of two pentagons in the cyclic orders
$(0,1,2,3,4)$ and $(5,6,7,8,9)$, with all edges between them.
Remove the edge $05$ and add a vertex $10$ adjacent precisely to
$0,1,4,5,6,9$. Write $\Gamma$ for this graph.

In the cube $[-1,1]^{11}$ take the subspace $Z_\Gamma$ of points $x$
such that any two distinct vertices $v,w$ with $|x_v|,|x_w|<1$
are adjacent. Give the vertices in numerical order the following
labels $c_v\in\mathbb F_2^4$, written as binary strings.
$$
0111,\ 1000,\ 1001,\ 0101,\ 1100,\ 0100,\ 0010,\ 0100,\ 1110,\ 0011,\ 0001.
$$
Let $G$ consist of sign changes $g$ with
$\sum_{v:g_v=-1}c_v=0$. The small cover $U$ is the orbit space
$Z_\Gamma/G$ with the quotient topology.

## Description

This [closed four-manifold](topological-manifold.md) is
[aspherical](aspherical.md) and [rationally acyclic](rationally-acyclic.md).
Its fundamental group is [infinite](finite-fundamental-group.md) and
[nonabelian](abelian-fundamental-group.md). The
[fixed-point property](../../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md)
follows from rational acyclicity and the
[finite cell structure](cw-complex.md).
