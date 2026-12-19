---
value: true
status: lean
lean: TopologyByExample.CWGTwo.cw
---
We construct a cell decomposition of $H$ and then of $G_2$ using
the [orbit maps and their sections](simply-connected.md).
Write $D^m=[-1,1]^m$ with the maximum norm.

*Lifting the base cell.* At either stage present $S^m$ by one vertex
$-u$ and one $m$-cell, where $m=5$ or $6$. Choose a characteristic
map $\phi:D^m\to S^m$ taking the boundary to $-u$ and the interior
homeomorphically onto its complement. For example, use
$x\mapsto x/(1-\|x\|)$ followed by inverse stereographic projection.
Choose $b<1$ strictly larger than the norm of the unique preimage of
$u$. For $\|x\|\le b$ put $L(x)=n(\phi(x))$. For $\|x\|\ge b$ put
$z=bx/\|x\|$ and
$$
L(x)=s(\phi(x))s(\phi(z))^{-1}n(\phi(z)).
$$
The last two factors together fix $u$. The formulas agree at radius
$b$ and give a continuous lift of $\phi$.

*Cells in the total space.* Fix a lift $a$ of $-u$. For each
characteristic map $\psi:D^j\to F$ of the fibre group $F$, take two maps
$$
y\longmapsto a\psi(y),\qquad
(x,y)\longmapsto L(x)\psi(y).
$$
Over the vertex and over the open base cell these identify the cell
interiors homeomorphically with disjoint sets exhausting the total
space, by the two product descriptions. A boundary in the fibre
coordinate goes into lower-dimensional cells. A boundary in the base
coordinate goes into the copy $aF$ of the whole fibre.

For $H$ the fibre $K$ is a three-sphere with cells of dimensions
$0,3$. Thus the cells of $H$ have dimensions $0,3,5,8$, and on
the base boundary the dimension drops since $3<5$. For $G_2$ the
fibre is $H$. This gives dimensions
$$
0,3,5,6,8,9,11,14.
$$
On the base boundary the dimension drops for the cells of dimensions
$9,11,14$. It remains to arrange that the boundary of the $6$-cell
lands in the $5$-skeleton.

*The six-cell.* Write $h_0$ for the vertex of $H$. On the boundary of
$D^6$ put $f(x)=a^{-1}L(x)\in H$. By cellular approximation
$f$ is homotopic in $H$ to a map into the $5$-skeleton of $H$.
Indeed, in the open $8$-cell one can first perturb the map to avoid
the centre. On the closed part of the domain mapping into the
coordinate cube of radius $1/2$, extend the coordinates to
$\mathbb R^6$ by Tietze's theorem and approximate them uniformly
there on this compact part by a smooth map to $\mathbb R^8$.
Its image has measure zero by Sard's theorem, so a small translation
avoids zero. Take the total error less than $1/4$. Use these
perturbed coordinates up to radius $1/4$ in the original image and
interpolate linearly back to the original coordinates by radius $1/2$.
The error bound keeps the interpolation away from zero on the annulus.
The straight-line deformation stays in the open cell wherever it
changes the map. Radial projection in the punctured closed $8$-cube
now deforms the map into the $5$-skeleton, since it fixes the boundary
and so descends through the attaching map.

Let $f_t$ be the resulting homotopy starting at $f$. The map
$f^{-1}f_1$ extends over the cube by putting
$E(x)=f(v)^{-1}f_{2\|x\|-1}(v)$ for $\|x\|\ge 1/2$, where
$v=x/\|x\|$, and $E(x)=1$ elsewhere. Replace $L$ by $LEh_0^{-1}$.
This is still a lift, and on the boundary its product with $h_0$
is $af_1$, as required.

At both stages the total space is Hausdorff by the pointwise
topology. Finitely many compact characteristic cubes map onto it,
so their disjoint union gives a quotient map and the topology is
the weak topology of the cells. $\blacksquare$
