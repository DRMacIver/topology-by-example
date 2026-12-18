---
value: true
status: lean
lean: TopologyByExample.LongRecognition.longLine_stronglyTwoHomogeneous
---
The long line is regular and [locally Euclidean](locally-one-euclidean.md),
hence [strongly locally homogeneous](../../theorems/regular-locally-euclidean-implies-strongly-locally-homogeneous.md).
On any open ray the homeomorphisms fixing its complement have open
orbits by strong local homogeneity. Since the ray is connected, there
is just one such orbit in it.

Given $x<y$ and $a<b$, choose $z$ below both $x$ and $a$. Move $x$ to
$z$ in $(-\infty,y)$, then $y$ to $b$ in $(z,\infty)$, then $z$ to
$a$ in $(-\infty,b)$, each time fixing the complement of the indicated
ray. The composite carries $(x,y)$ to $(a,b)$. Interchanging the two
halves of the [long line](index.md) while fixing $0$ reverses the order
and is a homeomorphism, so the same conclusion holds for pairs in
either order. $\blacksquare$

In particular the long line is
[bihomogeneous](../../theorems/strongly-2-homogeneous-implies-bihomogeneous.md).
