---
name: Joining two cell structures along a cylinder
kind: general
concerns:
  properties: [cw-complex, t2]
status: lean
lean: TopologyByExample.CWConnectedSum.cw_of_decompositions
---
## Statement

Let $n\ge2$. Let $X,Y$ be [Hausdorff](../properties/t2.md)
spaces obtained by attaching one $n$-cell each to finite
[CW complexes](../properties/cw-complex.md) $A,B$ of dimension
less than $n$. Write $\varphi,\psi$ for the characteristic maps on
the closed maximum-norm disk $D^n$, and put $x=\varphi(0)$ and
$y=\psi(0)$. Suppose some $p\in\partial D^n$ maps to a vertex
under both characteristic maps.

The subspace of $X\times Y$ given by
$$
(A\times\{y\})\cup(\{x\}\times B)
\cup\{c(u,t):u\in\partial D^n,\ 0\le t\le1\},
\qquad
c(u,t)=(\varphi(tu),\psi((1-t)u))
$$
is a CW complex.

## Proof

Retain the cells at the two ends. The open cylinder is disjoint
from them, since both coordinates there lie in open $n$-cells.
Its parameters are unique. The inverse of the first characteristic
map on the open cell recovers $tu$ and hence $t=\|tu\|$ and $u$.

Take $c(p,t)$ for the new edge. Its endpoints are the chosen vertices.
Choose a map $g:D^{n-1}\to\partial D^n$ taking the boundary to $p$
and the interior homeomorphically onto $\partial D^n\setminus\{p\}$.
For example, identify $\partial D^n$ radially with the unit sphere
and use its one-vertex structure with vertex at the chosen point.
On $D^{n-1}\times[-1,1]$ use the characteristic map
$$
(v,r)\longmapsto c\bigl(g(v),(r+1)/2\bigr).
$$
Its interior parametrizes exactly the part of the open cylinder off
the new edge. Its boundary goes to the two ends and the edge, so all
boundary values lie in lower-dimensional cells.

Each characteristic disk is compact and the target is Hausdorff.
Its map is therefore closed, and restricting over the corresponding
open cell gives a closed bijection onto that cell. The map from the
finite disjoint union of all closed disks is a closed surjection,
so the topology is the weak topology of the cells. $\blacksquare$
