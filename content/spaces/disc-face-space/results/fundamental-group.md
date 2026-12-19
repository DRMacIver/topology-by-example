---
name: The fundamental group is infinite cyclic
order: 1
status: lean
lean: TopologyByExample.FaceDisc.fundamentalGroup
---
## Statement

At every basepoint the fundamental group of the
[face space of the attached disc](../index.md) is isomorphic to $\mathbb Z$.

## Proof

By [path connectedness](../path-connected.md) we can take the vertex
$0$ as basepoint. Represent an edge step $a b$ by going up from $\{a\}$
to $\{a,b\}$ and down to $\{b\}$. Every loop is homotopic to an edge
walk. Indeed, subdivide its domain into intervals each mapped into an
open vertex star, using the Lebesgue number lemma. Each star has a
minimum, hence contracts to it by jumping there at the final time.
Replace each piece by the path through that minimum. At a subdivision
point the image face contains both neighbouring vertices. Inside the
contractible set of subfaces of that face we can replace the two steps
through it by the edge step. The same argument permits shortcuts across
triangles.

Replace passages through $z$ by walks around the inner ring using the
triangles through $z$. Move each $w_i$ to $x_i$ along their edge. The
two triangles of each quadrilateral let us replace an inner ring step
by the corresponding boundary step, and a step to a boundary neighbour
by a constant or a boundary step. Thus $A$ and $B$ generate. The inner
ring contracts through $z$ and also moves to $A A B^{-1}$, so $A$ alone
generates.

To see that $A$ has infinite order, assign potentials
$0,0,0,1,1,1,2,2,2,0$ in succession along the boundary walk of the
polygon before identification, and zero at every interior vertex.
Oriented differences $\phi(a,b)$ descend to the edges because the two
traversals of $A$ agree edge by edge. They sum to zero on each triangle
and to one on $A$.

Order pairs $(s,h)$ by extension, where $s$ is a face and $h$ assigns
integers to its vertices with $h(b)-h(a)=\phi(a,b)$. With the upper-set
topology the projection onto the face space is a covering map. Over each
open vertex star, prescribing the integer at that vertex defines an open
sheet projecting order-isomorphically onto the star, since the triangle
identities give a unique extension to each incident face. Lifting $A^n$
changes the integer at $0$ by $n$. Thus no nonzero power of $A$ can be
null homotopic. $\blacksquare$
