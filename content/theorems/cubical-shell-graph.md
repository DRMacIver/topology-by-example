---
name: Potentials on the lattice graph of a cubical shell
kind: general
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Rim.split
---
## Statement

Let $0<r\le n$ be integers. Take as vertices the points of
$\mathbb Z^3$ with $r\le\|x\|_\infty\le n$. The six *slabs*
are the parts of this shell given by a single inequality
$x_i\ge r$ or $x_i\le-r$. Join two vertices if they are at
distance at most one in the maximum norm and lie in a common slab, allowing
a vertex to be joined to itself.

Every [cocycle](cubical-wall-boxes.md) on this graph with values
in $\mathbb F_2$ has a potential. That is, if
$c_{xy}+c_{yz}=c_{xz}$ for every pairwise adjacent triple, then
$c_{xy}=p_x+p_y$ for some vertex values $p_x$ and every adjacent
pair $x,y$.

## Proof

First restrict to a single slab, a rectangular lattice box
with lower corner $l$. For $k\ge0$ truncate each coordinate
$x_i$ at $l_i+k$, obtaining $x^{(k)}$. This moves from $l$
to $x$ in finitely many steps. For adjacent $x,y$ the points
$$
x^{(k)},\quad x^{(k+1)},\quad y^{(k)},\quad y^{(k+1)}
$$
are pairwise adjacent, since in each coordinate both the input
values and the two truncation levels differ by at most one.
The cocycle therefore sums to zero round the quadrilateral.
Summing over $k$ shows that the sums along the paths from $l$
to the vertices give a potential on the slab.

The potential difference on two meeting slabs is constant since
the intersection is a connected rectangular lattice graph.
These constants give a cocycle on the graph of the six slabs,
since any three pairwise meeting slabs have a common vertex.
This graph is an octahedron, with opposite slabs nonadjacent.

Choose opposite vertices $u,v$ of the octahedron. Give $u$
value zero and its four neighbours the values of the cocycle
on the edges from $u$. The triangle equations give the required
differences round the four-cycle of neighbours. The difference
between the value at such a neighbour and the cocycle on its
edge to $v$ is constant round the cycle by the triangle equations
at $v$. Give $v$ this constant value. Subtracting the resulting
six values from the respective slab potentials makes them agree
on overlaps. Every edge lies in one slab, so the glued potential
works on the whole graph. $\blacksquare$
