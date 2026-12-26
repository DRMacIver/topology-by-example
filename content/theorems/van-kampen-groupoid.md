---
name: Seifert–van Kampen for group-valued path labels
kind: general
concerns: {properties: [path-connected, simply-connected]}
status: lean
lean: TopologyByExample.VanKampen.glue
---
## Statement

Let $(U_i)$ be any open cover of a space $X$, and let $G$ be a group.
A *representation of the fundamental groupoid* assigns an element of
$G$ to every path, invariant under homotopies fixing both endpoints.
A constant path has label $1$, and following a path labelled $a$ by
one labelled $b$ gives label $ba$.

Suppose each $U_i$ carries such a representation. If the two labels
of every path in $U_i\cap U_j$ agree for every $i,j$, there is a
unique representation on $X$ inducing all the given ones.

## Proof

Call a path small if it lies in a single $U_i$. It has a well-defined
label by the agreement hypothesis. Subdivide any path $p$ into small
paths and multiply their labels, later factors on the left. Such a
subdivision exists by the Lebesgue number lemma applied to the inverse
images of the $U_i$ on the parameter interval. Refining the subdivision
preserves the product by the local concatenation rule, since changing
the speed of a path by a piecewise linear increasing reparametrisation
gives a homotopic path in the same open set. Indeed, interpolate linearly
between the reparametrisation and the identity. Any two subdivisions
have a common refinement.

The product recovers the given label of a small path. Subdividing
a concatenation at the joining time and then subdividing each half
gives the concatenation rule. The same rule forces any extension to
take these values.

It remains to check homotopy invariance. Given a homotopy relative to
the endpoints, subdivide its parameter square into a rectangular grid
so fine that each small rectangle maps into one $U_i$. This is again
possible by the Lebesgue number lemma. On a rectangle the two increasing
edge paths from the lower left to the upper right are homotopic by
straight-line interpolation inside the rectangle. Thus the products
of labels on their images agree. Interchanging one horizontal step and
one vertical step at a time shows that every increasing grid path
between the opposite corners of the full square has the same product.
The two vertical sides of the square map to constant paths. Comparing
the two outer routes now gives equality of the labels along the bottom
and top. $\blacksquare$
