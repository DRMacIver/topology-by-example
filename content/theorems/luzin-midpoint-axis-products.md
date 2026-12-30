---
name: 'Self-maps of products of distinct selected axes act coordinatewise'
kind: general
concerns:
  properties: [connected, punctiform, rigid, fixed-point-property]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.Products.classification_properties
---
## Statement

Let $L\subseteq(-1,1)$ satisfy the [Luzin condition](luzin-resolution-sites.md)
and meet every nonempty open subinterval uncountably. Let $E_i\subseteq L$,
for $i\subseteq\mathbb R$, be such that for all $i,j$, every continuous
$g:A_L\to\mathbb R$ and every nonempty open $U\subseteq(-1,1)$,
uncountably many $y\in E_j\cap U$ satisfy both numbered conditions of the
[choice of sites](luzin-midpoint-axis-family.md). Call the
[midpoint axes](resolved-prism-axis-fixed.md) $A_i=A_{E_i}$ *selected axes*.
For a set $S$ of indices put $P_S=\prod_{i\in S}A_i$.

Every continuous self-map of $P_S$ acts separately in each coordinate,
clamping it to a closed subinterval of positions. Conversely any such
choice of intervals gives a continuous self-map. Thus each $P_S$ is
[rigid](../properties/rigid.md) and has the
[fixed-point property](../properties/fixed-point-property.md).
It is also connected and punctiform.

## Proof

The argument for [maps between the axes](luzin-midpoint-axis-incomparable.md)
uses only these hypotheses on the sets $E_i$.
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
