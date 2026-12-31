---
value: true
status: lean
lean: TopologyByExample.RudinDiagonal.euclidean
---
## Proof

Include the upper square among the charts. All charts are continuous
by definition. They preserve the abscissa and increase strictly in
the absolute value of the ordinate along each fibre, so they are
injective. To prove openness, take a rectangle about a parameter
$(x,y)$ in a chart $f$.

*Upper points.* Suppose $f(x,y)\in A$. Choose $u<y<v$ in the
rectangle on the same vertical line. The collapsed height of $f(x,y)$
lies strictly between the heights at $u$ and $v$. Let $g$ be another
chart containing $f(x,y)$. The collapse is continuous in each chart,
so near the corresponding parameter of $g$ its abscissa $x'$ stays
in the rectangle's horizontal interval and its height stays strictly
between the collapsed heights of $f(x',u)$ and $f(x',v)$. These
points lie in $A$ and belong to the image of the rectangle by the
intermediate value theorem.

*Lower points.* At any lower point over $x$, every chart containing
the point agrees near $x$ with $f_x$ up to a translation in the
$h$-coordinate. Indeed, the chart centred at $x$ uses the identity.
Every other occurrence of the lower fibre lies inside a copied strip.
There the assertion follows by induction, since the
[changes of parameter](index.md) compose by addition in this coordinate.
The transition map is therefore a homeomorphism near the point.
The image of the rectangle is again a neighbourhood in every chart.

The images of the charts cover $M$, and each is an open copy of
$(0,1)^2$, homeomorphic to $\mathbb R^2$. $\blacksquare$
