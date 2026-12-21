---
value: true
status: lean
lean: TopologyByExample.Zigzag.circle_compactOpen
---
The vertex points are precisely the closed points. In the union
of all vertex circles each circle is a connected component, and
the same holds in the union of all edge circles. A homeomorphism
therefore permutes the circles of each kind. Testing the image of
one point in its edge or its vertex star shows that the stabiliser
of each circle contains a neighbourhood of the identity.

Evaluation is continuous by [local compactness](locally-compact.md).
Suppose $(g,t)$ tends to $(f,x)$ along an ultrafilter. Then
$h=g\circ f^{-1}$ tends to the identity. The points $t$ concentrate
on one circle, which $h$ eventually preserves. By compactness,
$h^{-1}(t)$ has a limit $y$ on that circle. Evaluation shows that
$t$ also tends to $y$. By the [limit argument](coherent.md),
$y$ specialises to $x$. Hence $h^{-1}(t)$ tends to $x$, and
$g^{-1}(t)$ tends to $f^{-1}(x)$. This gives continuous inverse
evaluation. Passing to the compact-open topology gives continuity
of inversion and, by evaluating twice, of composition. $\blacksquare$
