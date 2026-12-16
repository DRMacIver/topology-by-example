---
name: Embedded arcs in a product with the plane
kind: general
concerns: {properties: [embedded-arc-connected, path-connected, t1]}
status: lean
lean: TopologyByExample.EmbeddedArcs.plane
---
## Statement

If $X$ is nonempty, [path connected](../properties/path-connected.md) and
[$T_1$](../properties/t1.md), then $X\times\mathbb R^2$ is
[connected by embedded arcs](../properties/embedded-arc-connected.md).

## Proof

Let $(x,a)$ and $(y,b)$ be distinct points. Choose a path from $x$ to
$y$ and reparametrize it to be constant on the first and last thirds
of the interval. If $a\ne b$, combine this path with the straight
segment from $a$ to $b$. The plane coordinate separates the images
of any distinct parameters by disjoint open sets.

If $a=b$, combine the path with the plane loop
$$
t\longmapsto a+(t(1-t),t^2(1-t)).
$$
The plane coordinate still separates distinct parameters except
for $0,1$, since for $0<t<1$ the ratio of the two displacements
recovers $t$. To separate the endpoints in the image, restrict the
first displacement to be less than $2/9$. This misses the whole
middle third. Now omit $y$ from the $X$ coordinate in one
neighbourhood and $x$ in the other. These are open conditions
since $X$ is $T_1$, and the neighbourhoods are disjoint on the image.

Thus the path in either case is injective with Hausdorff image.
Compactness of the interval makes it a homeomorphism onto that
image. $\blacksquare$
