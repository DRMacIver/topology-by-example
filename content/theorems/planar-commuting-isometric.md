---
name: 'Common fixed points for isometric embeddings of a plane set'
kind: general
concerns:
  properties: [metrizable, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.common_on_isometric_set
---
## Statement

Let $A$ be any nonempty subset of the Euclidean plane, and let
$(f_i)_{i\in I}$ be commuting isometric embeddings $A\to A$.
Suppose each $f_i$ has a fixed point in $A$ and each composition
$f_j\circ f_i$ has a fixed point in $A$. Then there is a common
fixed point in $A$.

## Proof

The assertion is clear if every member is the identity. Otherwise
choose $f$ in the family with $f(a)\ne a$ and a point $x$ fixed
by $f$. Unless $x$ already works, choose $g$ in the family moving
$x$. Then $y=g(x)\ne x$ is also fixed by $f$.

For every point $b$ moved by $f$, all fixed points of $f$ lie on
the perpendicular bisector of $b,f(b)$, since $f$ preserves
distances. In particular that bisector is the line through $x,y$.
The perpendicular bisector of $x,y$ intersects this line in just
one point.

Take a fixed point $u$ of $g$.

* If $f(u)=u$, then every common fixed point of $f,g$ lies on both
  lines. Use $b=a$ for the first line and $g(x)=y$ for the second.
  Thus $u$ is the unique common fixed point of $f,g$.
* If $f(u)\ne u$, take $b=u$. The composition $g\circ f$ sends
  $u$ to $f(u)$ by commutativity, and sends $x$ to $y$.
  Every fixed point of this composition again lies on both lines.
  The composition has a fixed point by hypothesis, so it has
  exactly one.

In either case every family member preserves the singleton just
found by commutativity. Its point is fixed by all of them.
$\blacksquare$
