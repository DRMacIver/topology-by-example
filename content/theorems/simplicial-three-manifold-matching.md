---
name: Pairing faces in a complex with spherical vertex links
kind: general
concerns: {properties: [locally-n-euclidean]}
status: lean
lean: TopologyByExample.PL.exists_matching_of_finite_stars
---
## Statement

If $K$ is a locally finite [simplicial complex](../glossary/simplicial-complex.md)
whose vertex links satisfy the [two-sphere conditions](simplicial-three-manifold-links.md),
then the faces of $K$ can be partitioned into pairs $p\subset q$ with
$|q|=|p|+1$.

## Proof

Put the vertices and triangles on the left and the edges and tetrahedra
on the right. These are all the faces, by the dimension condition on
the links. Join two faces when one is obtained by adding a single
vertex to the other. We shall show that on either side every finite
family has at least as many neighbours as members.

*Counting in a link.* The graph of each vertex link has $E=3V-6$,
since $V-E+F=2$ and $3F=2E$. Every subgraph on $a$ vertices has
at most $3a$ edges. Indeed the link is a
[two-sphere](simplicial-spherical-surface.md), so this is the planar
graph bound. For a connected component on $n\ge3$ vertices with $m$
edges and $f$ complementary regions on the sphere, Euler's formula
gives $n-m+f=2$. Each boundary walk has length at least three,
counting both traversals of a bridge, since the graph is simple
and the component has at least three vertices. Thus $3f\le2m$
and $m\le3n-6$. Smaller components have at most one edge each.

Write $A,B,C,D$ for finite sets of vertices, triangles, edges and
tetrahedra respectively. At a vertex $v$ write $b_v,c_v$ for the
numbers of members of $B,C$ containing $v$. In its link these count
edges and vertices respectively.

*From the left.* Take $C,D$ to be the neighbours of $A,B$. The
$b_v$ edges of the link have their endpoints among the $c_v$ vertices,
so $b_v\le3c_v$. For $v\in A$ we have all the link vertices, hence
$b_v+6\le3c_v$. Summing gives
$$
3|B|+6|A|\le6|C|.
$$
Each triangle is in two tetrahedra by edge pairing in the link of
one of its vertices. Therefore $2|B|\le4|D|$, and together these
inequalities give $|A|+|B|\le|C|+|D|$.

*From the right.* Now take $A,B$ to be the neighbours of $C,D$.
For $v\in A$, each of the $E-b_v$ remaining edges in its link has
both endpoints among the $V-c_v$ remaining vertices. Hence
$E-b_v\le3(V-c_v)$, which gives $3c_v\le b_v+6$.
Outside $A$ we have $c_v=0$, so
$$
6|C|\le3|B|+6|A|.
$$
This time $4|D|\le2|B|$ and thus $|C|+|D|\le|A|+|B|$.

*Pair all faces.* For a left vertex $p$ in the incidence graph, give its
neighbour set $N(p)$ the discrete topology. It is finite by local
finiteness and nonempty by the first inequality for a singleton.
The product $\prod_p N(p)$ is [compact by Tychonoff's theorem](tychonoff.md).
Requiring choices at two distinct vertices to differ is a closed
condition. A finite list of such conditions can be met by matching
the finitely many left vertices involved.

Indeed, use induction on the size of that finite family. A family of
size at most one is immediate. If a nonempty proper subfamily has
exactly as many neighbours as members, match it by induction. Remove
its neighbours from the other choices. The inequality for the union
of this subfamily and any part of the remainder gives the required
inequality on the remainder, so induction applies again. Otherwise
every nonempty proper subfamily has a spare neighbour. Choose any
one pair and delete its two ends. All required inequalities persist.

Compactness now gives an injection $f$ from left to right along edges.
The second inequality gives an injection $g$ in the reverse direction.
Let $T$ be the least set containing the left vertices missed by $g$
and stable under $g\circ f$. Then $g(y)\in T$ precisely when
$y\in f(T)$, since $T$ is the union of the successive images of
the missed vertices under $g\circ f$. Thus $f$ on $T$ and $g^{-1}$
on the complement give a bijection using only adjacent pairs.
$\blacksquare$
