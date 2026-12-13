---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.TbeOp5701.countableHomeomorphismGroup
---
Every homeomorphism takes lines to lines. Indeed, a nondegenerate line is infinite and has the cofinite topology. Its image is a proper closed set, hence covered by finitely many lines. One of them meets the image in an infinite closed subset and must contain the whole image. Applying the same argument to the inverse shows that the image is the entire line, since two distinct lines have at most one point in common.

Suppose a homeomorphism fixes the four vertices of the unit square. It preserves each axis and the diagonal $x=y$. Since disjoint lines remain disjoint, it permutes the lines parallel to each of these three lines within their respective families. Thus it has the form $(x,y)\mapsto(f(x),g(y))$, with $f(x)-g(y)$ depending only on $x-y$. Setting $y=0$ gives
$$
f(x)-g(y)=f(x-y).
$$
Setting $x=y$ now gives $f=g$. Hence $f$ is additive and fixes $1$, so it fixes every rational number.

Two homeomorphisms agreeing on the vertices therefore coincide, by composing one with the inverse of the other. There are only countably many choices for their four images.
