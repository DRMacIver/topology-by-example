---
name: Odd-degree torsion from a cyclic action on a product of polygons
kind: general
concerns:
  properties: [aspherical, torsion-free-fundamental-group, torsion-free-homology]
status: lean
lean: TopologyByExample.AveragedCones.torsion_of_polygon_action
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md), $x\in X$ and
$G=\pi_1(X,x)$. Let $H=\langle h\rangle$ be cyclic of order $b>1$
with a homomorphism $i:H\to G$.

Take a finite product of polygons with $b$ edges each, labelled
cyclically by $H$. Suppose $G$ acts by permuting and rotating the
factors, and its action on the oriented cellular chains factors
through a finite quotient $Q$ of $G$. Suppose there is a nonempty
set $J$ of factors such that, acting through $i$,

- $H$ fixes the index of each factor in $J$ and acts faithfully
  on that polygon by rotations,
- one can choose a vertex in each remaining factor so that $H$
  takes each chosen vertex to the one in the image factor.

Then $H_{2|J|-1}(X;\mathbb Z)$ has a nonzero element killed by $b$.

## Proof

Work in the path component of $x$. Its positive homotopy groups
are unchanged since based spheres of positive dimension and their
homotopies have path connected images. Its homology
[embeds in that of $X$](homology-splitting-for-path-components.md).
Let $A$ be its [marked resolution](aspherical-marked-resolution.md).

Write $T$ for the product chains and $B$ for the subcomplex with
the factors outside $J$ fixed at the chosen vertices. As in the
[product of polygons construction](aspherical-finite-group-unbounded-homology.md),
order the factors and use a minus sign for each preceding edge
in a boundary term and for each inversion of edge factors in the
action. This gives a chain action. Both complexes are acyclic after
augmentation, by contracting one factor at a time to a vertex.
The contraction on a polygon uses the path in the tree obtained
by deleting one edge, sending the deleted edge to the face. This
works also for $b=2$ with two edges joining the same vertices.

Put $d=2|J|$. On $B$ the $H$-action has positive signs, since only
fixed indices can carry edges. Below degree $d$ it is free on the
basis, since some factor in $J$ is a vertex or edge. In degree $d$
there is a single cell. Let $L:T_d\to\mathbb Z$ sum the coefficients
of all cells without edges. It is invariant and kills boundaries,
since replacing a face by an edge contributes nothing and the two
endpoints of an edge contribute with opposite signs.

Write $D_j=h-1$ for even $j$, $D_j=\sum_{t\in H}t$ for odd $j$.
Their consecutive products are zero. Start with vertices $a_0,b_0$
in $A,B$ and successively fill
$$
 \partial a_{j+1}=D_j a_j,\qquad \partial b_{j+1}=D_j b_j
$$
up to degree $d$, using augmented acyclicity. We claim $b\nmid Lb_d$.
Otherwise $b_d=D_{d+1}c_d$ on the single top cell. Descend through
$b_j=\partial c_{j+1}+D_{j+1}c_j$, starting with $c_{d+1}=0$.
Indeed, taking boundaries one degree higher gives
$D_j(b_j-\partial c_{j+1})=0$. On each free orbit the kernel of
$D_j$ is the image of $D_{j+1}$, since invariants are multiples
of the orbit sum and chains of sum zero are sums of successive
differences. Augmentation in degree zero would now give $b\mid 1$.

Choose an equivariant chain map $F:A\to T$ preserving augmentation.
Send one vertex per basis orbit to a vertex, then fill the mapped
boundaries of orbit representatives and extend equivariantly,
using freeness of the marked basis. There are chains $u_j$ in $T$
with
$$
 F a_j-b_j=\partial u_{j+1}+D_{j+1}u_j .
$$
Take $u_0=0$ and fill the difference of vertices. At each later
step $F a_j-b_j-D_{j+1}u_j$ is a cycle by the preceding equation
and $D_{j+1}=D_{j-1}$. Filling it gives $u_{j+1}$. In degree $d$
we get $LF a_d\equiv Lb_d\not\equiv0\pmod b$.

In the coinvariants $\partial\bar a_d=b\bar a_{d-1}$ and
$\partial\bar a_{d-1}=0$. If $\bar a_{d-1}$ bounds, lift a filling
to $v$ in $A$. Then $w=a_d-bv$ has boundary a sum of translation
differences. Consequently $\sum_{q\in Q}qFw$ is a cycle, since
summing over $Q$ kills every such difference after applying $F$.
The cycle bounds in $T$, giving $|Q|\cdot LFw=0$. Hence $LFw=0$
in $\mathbb Z$, contrary to $b\nmid LF a_d$. $\blacksquare$
