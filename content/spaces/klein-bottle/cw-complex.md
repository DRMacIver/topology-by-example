---
value: true
status: lean
lean: TopologyByExample.CWKleinBottle.cwComplexSpace
---
The Klein bottle is Hausdorff. Let $q(z)\ne q(w)$. Every group element is an
isometry of the plane, and only finitely many of them take a point of the closed
disc $\overline{B}(z,1)$ into $\overline{B}(w,1)$
(see the [planar covering](results/fundamental-group.md)); none of these takes $z$
to $w$. Choose $0<\varepsilon<1$ with $2\varepsilon$ smaller than $|g(z)-w|$ for each
of them. Then no group element takes a point of $B(z,\varepsilon)$ into
$B(w,\varepsilon)$. The images $q(B(z,\varepsilon))$ and $q(B(w,\varepsilon))$ are
open, since the inverse image of each is a union of images of a ball under group
elements, and they are disjoint.

Take the images of one corner, the interiors of the bottom and left
edges, and the open square as open cells. These sets partition the
[Klein bottle](index.md) by uniqueness of representatives in $[-1,1)^2$.
The closed edges and the closed square give characteristic maps whose
boundaries map into lower-dimensional cells by the edge identifications.
Each map restricts to a homeomorphism on the interior, since it is a
closed map from a compact space to a Hausdorff space and the preimage
of the open cell is its interior. These finitely many closed cell maps
cover the space, so they give the weak topology. $\blacksquare$
