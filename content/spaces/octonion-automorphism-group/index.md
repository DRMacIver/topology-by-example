---
name: Octonion automorphism group
aliases: ['$G_2$', 'compact $G_2$']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CWGTwo.G
  module: TopologyByExample.Spaces.CWGSpace
forms:
  subject: the octonion automorphism group
---
## Definition

Let $\mathbb H$ be the real quaternions, with orthonormal basis
$1,\mathbf i,\mathbf j,\mathbf k$ and multiplication determined by
$\mathbf i^2=\mathbf j^2=\mathbf k^2=\mathbf i\mathbf j\mathbf k=-1$.
Quaternion conjugation $a\mapsto\bar a$ fixes the real coordinate and
negates the other three.

The *real octonions* form the Euclidean space
$\mathbb O=\mathbb H\oplus\mathbb H$ with the sum inner product and
multiplication
$$
(a,b)(c,d)=(ac-\bar d b,\,da+b\bar c).
$$
The unit is $e=(1,0)$. The *imaginary* octonions are the vectors in
$e^\perp$. Fix three imaginary units
$$
p=(\mathbf i,0),\qquad q=(\mathbf j,0),\qquad r=(0,1).
$$
The **octonion automorphism group** $G_2$ consists of the real linear
isometries $g:\mathbb O\to\mathbb O$ satisfying $g(e)=e$ and
$g(xy)=g(x)g(y)$ for all $x,y\in\mathbb O$. Give it the topology of
pointwise convergence, the subspace topology from
$\mathbb O^{\mathbb O}$ with the product topology.

## Description

Under [composition](admits-topological-group-structure.md), $G_2$ is a
[compact](compact.md), [simply connected](simply-connected.md)
topological group. It has a [CW decomposition with eight cells](cw-complex.md).
Its [fifth integral homology contains an element of order two](torsion-free-homology.md).
