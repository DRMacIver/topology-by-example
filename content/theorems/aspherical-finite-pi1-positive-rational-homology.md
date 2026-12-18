---
name: Rational homology of aspherical spaces with finite fundamental groups
kind: general
concerns:
  properties: [aspherical, finite-fundamental-group, rationally-acyclic, euler-characteristic-zero]
status: lean
lean: TopologyByExample.AveragedCones.vanishing
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md) with
[finite fundamental groups](../properties/finite-fundamental-group.md).
Then $H_n(X;\mathbb Q)=0$ for every $n>0$.

## Proof

Choose a point $x$ in each path component. To cone a singular simplex
$\sigma$ to the point $x$ in its component, we first need paths from
$x$ to its vertices. Arbitrary choices can leave loops on the boundaries
of triangles that do not bound discs. We keep track of the path classes
and average over all compatible choices.

A *mark* on $\sigma$ assigns to every $t\in\Delta^n$ a homotopy class
$m(t)$ of paths from $x$ to $\sigma(t)$, relative to the endpoints.
We require that following $m(t)$ by the image under $\sigma$ of any
path from $t$ to $u$ gives $m(u)$. The simplex is contractible, so
any choice at one point extends uniquely to a mark. There are finitely
many choices, since appending a fixed return path identifies them with
$\pi_1(X,x)$. In particular, restriction to each face gives a bijection
on marks, as we can evaluate at a point of that face.

For every marked simplex choose a cone $c(\sigma,m)$ with first
vertex $x$, opposite face $\sigma$, and remaining faces the cones
already chosen for the marked faces of $\sigma$. For a vertex use a
representative of its assigned path class. For an edge the two chosen
paths and the edge form a nullhomotopic loop by compatibility of the
mark, so the triangle can be filled. In dimension $n\ge 2$ the prescribed
faces agree on overlaps by induction, since restricting the mark in
either order gives the same result. They define a map $S^n\to X$,
which extends across the ball by asphericity.

Let $C\sigma$ be the arithmetic mean of the cones over its marks,
and extend $C$ linearly over $\mathbb Q$. In the boundary of every
cone the opposite face contributes $\sigma$. Since restriction is a
bijection on marks, the mean of face $i+1$ is exactly $C$ applied
to face $i$ of $\sigma$, with the opposite boundary sign. Thus
$\partial C+C\partial=1$ in positive degrees, and every cycle $z$
of positive degree bounds $Cz$. $\blacksquare$
