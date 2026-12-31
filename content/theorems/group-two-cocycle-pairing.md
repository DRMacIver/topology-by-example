---
name: Pairing group cocycles with commuting loops
kind: general
concerns:
  properties: [path-connected, rationally-acyclic]
status: lean
lean: TopologyByExample.PolygonCover.pairings
---
## Statement

Let $X$ be path connected and $x\in X$. Multiply elements of
$\pi=\pi_1(X,x)$ in order of traversal. Choose a path from $x$ to
each point of $X$, constant at $x$. For a continuous $f\colon X\to X$
write $F$ for the endomorphism of $\pi$ given by applying $f$ to a
loop and adjoining the chosen path to $f(x)$ and its reverse.

Each function $C\colon\pi\times\pi\to\mathbb Q$ satisfying
$$
C(g,h)+C(gh,k)=C(g,hk)+C(h,k)
$$
gives a linear functional $E_C$ on $H_2(X;\mathbb Q)$. Each commuting
pair $g,h\in\pi$ gives a class $z(g,h)$ in this homology group such
that for all $C$ and $f$ as above
$$
E_C(f_*z(g,h))=C(Fg,Fh)-C(Fh,Fg).
$$

## Proof

Close each edge of a singular simplex to a loop using the chosen
paths to its endpoints. Write $g_{ij}$ for the resulting class for
the edge from $i$ to $j$. Each triangle gives $g_{ij}g_{jk}=g_{ik}$
by homotopy across the triangle and cancellation of the paths to
the middle vertex.

On a singular two-simplex take the value $C(g_{01},g_{12})$.
Its linear extension kills the boundary of every three-simplex by
the displayed identity with $g=g_{01},h=g_{12},k=g_{23}$.
This defines $E_C$ on homology.

Choose loops $p,q$ representing $g,h$, and set $r=pq$.
Take two triangles with successive edges $p,q$ and $q,p$
respectively, and with the same third edge $r$ from vertex $0$ to
vertex $2$. These boundary maps extend to the triangles since
both composites are homotopic to $r$ relative to their endpoints.
Subtracting the second triangle from the first gives a cycle,
which defines $z(g,h)$. Applying $f$ and evaluating on its two
triangles gives the asserted difference. $\blacksquare$
