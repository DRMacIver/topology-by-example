---
name: Triangle fibre product four-manifold
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.TriangleGroups.PairedPlanes.nonempty}
lean:
  type: TopologyByExample.TriangleGroups.PairedPlanes.Space
  module: TopologyByExample.Spaces.TrianglePair.Properties
forms:
  subject: the triangle fibre product four-manifold
---
## Definition

Use the two triples $n=(2,17,55)$ and $n'=(3,7,13)$.
For each triple take the [triangle group](../../theorems/triangle-group-reduction.md)
$$
W=\langle s_0,s_1,s_2\mid s_i^2=(s_{i+1}s_{i+2})^{n_i}=1\rangle,
$$
with indices cyclic modulo three. Let $D$ be the subgroup of even words
and $r_i=s_{i+1}s_{i+2}$. Use primes for the second triple.

To specify the planes and the actions, put $c_i=\cos(\pi/n_i)$.
Let $B$ be the symmetric bilinear form on $\mathbb R^3$ whose matrix
has entries
$$
B_{ii}=1-c_i^2,\qquad B_{ij}=c_k+c_i c_j
\quad(\{i,j,k\}=\{0,1,2\}).
$$
For the coordinate vector $e_0$ put
$$
P=\{x:B(x,x)=1,\ B(e_0,x)>0\}.
$$
The reflection $s_i$ sends $x_i$ to $-x_i$ and each other coordinate
$x_j$ to $x_j+2c_kx_i$, where $k$ is the remaining index.

Map $D,D'$ onto the alternating group $A_{17}$ on $\{0,\ldots,16\}$
by the following [generating pairs](../../theorems/triangle-fibre-product-perfect.md),
composing from right to left.
$$
\begin{aligned}
\lambda(r_0)&=(0\,3)(7\,11),\\
\lambda(r_1)&\colon j\longmapsto j+13\pmod {17},\\
\lambda'(r'_0)&=(0\,1\,12)(3\,7\,10)(4\,13\,11)(5\,9\,16)(8\,15\,14),\\
\lambda'(r'_1)&=(0\,13\,11\,2\,16\,9\,5)(1\,6\,15\,4\,10\,7\,12).
\end{aligned}
$$
Let
$$
\Gamma=\{(u,v)\in D\times D':\lambda(u)=\lambda'(v)\}.
$$
The **triangle fibre product four-manifold** is the orbit space
$M=(P\times P')/\Gamma$ for the coordinatewise action, with the
quotient topology.

## Description

This [compact](compact.md), [path connected](path-connected.md)
[four-manifold](locally-n-euclidean.md) has a
[CW structure](cw-complex.md). Its [universal cover](results/covering.md)
is homeomorphic to $\mathbb R^4$. The
[fundamental group](results/fundamental-group.md) is infinite and
perfect. The [integral homology](results/integral-homology.md)
is torsion-free, with the odd groups zero and the fourth group
infinite cyclic.

Every continuous self-map is [homotopic to a constant or to the
identity](results/self-maps.md). Since the
[Euler characteristic is positive](euler-characteristic-zero.md),
[every such map has a fixed point](fixed-point-property.md).
