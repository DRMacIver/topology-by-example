---
value: true
status: lean
lean: instance
---
## Proof

Take a convex open neighbourhood $U$ of $x$ in the ambient product.
We join every sufficiently nearby point $y$ of the space to $x$ inside
$U$. This makes path components of relatively open sets open.

At the origin take a straight segment. At a nonzero multiple of $v_n$
require $y_n>0$. Then $y$ lies on the same radial segment or in an
incident triangle. At a point $a v_n+b d_A$ with $a,b>0$ require
$y_A>y_n>0$, which confines $y$ to the same triangle.

At a nonzero multiple of $d_A$, require $y_A>0$ and truncate each
coordinate $y_i$ to $\min(y_i,y_A)$. This operation is continuous and
fixes $x$, so for nearby $y$ the result lies in $U$. If $y$ lies on
the same radial segment or an incident triangle, join it directly to
$x$. Otherwise $y$ has a positive coordinate at some $n\in A$, and
truncation moves it along its triangle to $y_n v_n$. Join this point
to $x$ in the triangle for $n,A$. Convexity keeps both segments in $U$. $\blacksquare$
