---
value: true
status: lean
lean: TopologyByExample.Zigzag.compactOpen
---
Use the [pieces](coherent.md) consisting of single circles
and individual poles. On an edge assign heights $0,1,2$ to the
circle, inner poles and outer poles respectively. On a vertex
add one to each of these heights.

At a fixed height each piece is relatively clopen. Adjoining all
lower heights to it or to its relative complement gives an open
set by the incidence rules. Strict specialisation therefore raises
height, since each piece is Hausdorff. Every point of positive
height has a predecessor one step below, using the corresponding
edge point for vertices. Thus height is the maximum length of
a strict specialisation chain ending there. Homeomorphisms preserve
height and permute the pieces, which are the connected components
at each height. For a given piece, testing the image of one point
in the open set formed by adding all lower heights shows that its
stabiliser contains a neighbourhood of the identity.

Evaluation is continuous by [local compactness](locally-compact.md).
Suppose $(g,t)$ tends along an ultrafilter to $(f,x)$, and put
$h=g\circ f^{-1}$. Then $h$ tends to the identity. The points
$t$ concentrate on a single piece $P$, and eventually $h$ stabilises
$P$. Hence $h^{-1}(t)$ has a limit $y$ in $P$. By evaluation,
$t=h(h^{-1}(t))$ also tends to $y$. The
[limit property of the piece](coherent.md) shows that $y$ specialises
to $x$. Thus $h^{-1}(t)$ tends to $x$ and $g^{-1}(t)$ tends to
$f^{-1}(x)$. This proves continuity of inverse evaluation.
Passing to the compact-open topology gives continuity of inversion
and, by evaluating twice, of composition. $\blacksquare$
