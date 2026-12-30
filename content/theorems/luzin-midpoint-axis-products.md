---
name: 'Self-maps of products of distinct selected axes act coordinatewise'
kind: general
concerns:
  properties: [connected, punctiform, rigid, fixed-point-property]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.Products.classification
---
## Statement

Take a family of [selected axes](luzin-midpoint-axis-family.md)
with the stated test property. Form the product $P_S$ of the axes
with indices in any set $S$, using each at most once.

Every continuous self-map of $P_S$ acts separately in each coordinate,
clamping it to a closed subinterval of positions. Conversely any such
choice of intervals gives a continuous self-map. Thus each $P_S$ is
[rigid](../properties/rigid.md) and has the
[fixed-point property](../properties/fixed-point-property.md).
It is also connected and punctiform.

## Proof

The argument for [maps between the axes](luzin-midpoint-axis-incomparable.md)
uses only the test property once the family is chosen.
Given $f:P_S\to A_j$, varying a single coordinate $i\ne j$ leaves $f$
unchanged since the resulting map $A_i\to A_j$ is constant.

If $x,y$ agree in coordinate $j$, or if $j\notin S$, replace finitely
many coordinates of $x$ by those of $y$. The result still maps to
$f(x)$. These points converge to $y$ over the directed set of finite
subsets of $S$, so $f(y)=f(x)$ by continuity and Hausdorffness.

For a self-map apply this argument to each output coordinate $j$.
Holding all other inputs fixed exhibits this coordinate as a
continuous self-map of $A_j$, hence a clamp. The converse follows
from continuity of the coordinate maps. Every resulting self-map
fixes its image pointwise, giving the fixed-point and rigidity claims.

Connectedness is preserved by products. Every compact connected
subset projects to a compact connected subset in each factor, hence
to a singleton if nonempty, so the product is punctiform.
$\blacksquare$
