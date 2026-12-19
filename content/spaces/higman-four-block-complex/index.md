---
name: The aspherical four-block complex with Higman fundamental group
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.HigmanAsphericalRealization.pathConnected, lean_proof: "TopologyByExample.HigmanAsphericalRealization.pathConnected.nonempty"}
lean:
  type: TopologyByExample.HigmanAsphericalRealization.Space
  module: TopologyByExample.Spaces.HigmanAsphericalRealization
forms:
  subject: the aspherical four-block complex with Higman fundamental group
---
## Definition

Let $C$ be the face order of a four-edge circle with vertices $c_i$ and
edges $d_i$ from $c_i$ to $c_{i+1}$, numbering modulo four. Let $J$ have
order $0<1>2<3>4$. Begin with four copies of $C\times J$, indexed by
$b\in\mathbb Z/4$, and an extra point $v$.

For each $b$ put $z_j=(b-1,c_0,j)$, and let $L_b$ consist of $v$ and
the five $z_j$, with $v<z_0,z_4$ and the comparisons of $J$ on the $z_j$.
Use two order maps from $C$ to $L_b$.

| | $c_0$ | $d_0$ | $c_1$ | $d_1$ | $c_2$ | $d_2$ | $c_3$ | $d_3$ |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| $f_0$ | $v$ | $z_1$ | $z_2$ | $z_3$ | $v$ | $v$ | $v$ | $v$ |
| $f_4$ | $v$ | $z_1$ | $z_2$ | $z_3$ | $v$ | $z_1$ | $z_2$ | $z_3$ |

Add the comparisons $f_j(c)<(b,c,j)$ for $c\in C$ and $j=0,4$.
Take the transitive closure and form the geometric realisation $E$ of
the order complex. Its nonempty simplices are the chains among the
$161$ points. The subcomplex on $L_b$ and the $b$th copy of $C\times J$
is called block $b$.

## Description

This [aspherical](aspherical.md), [acyclic](acyclic.md) complex has
[Higman's group](abelian-fundamental-group.md) as its fundamental group.
The [84-vertex order complex](../higman-order-complex/index.md)
has the same group but is [not aspherical](../higman-order-complex/aspherical.md).
