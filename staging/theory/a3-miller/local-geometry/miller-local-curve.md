---
name: Local curves in the Miller continuum
kind: general
status: lean
lean: TopologyByExample.MillerPlane.exists_localCurve
---
## Statement

Let $K$ be the planar bucket-handle continuum in its polygonal arch
representation, with central band $C\times[-1,1]$. Let $\delta\subseteq K$
be countable, and suppose that its closure in $K$ contains

$$K\cap((l,r)\times(c,d)),$$

where $-1\le c<d\le1$ and $(l,r)$ meets the Cantor set $C$.
Let $H$ be a countable plane set disjoint from $\delta$.

There is a compact graph curve $J\subseteq(l,r)\times(c,d)$ disjoint
from $H$ such that $J\cap K$ separates $K$. Its cap coordinates lie
outside $C$, its horizontal Cantor window has cardinality $\mathfrak c$,
and each retained vertical fibre meets $J$ in at most two points. On each
of its two graphs, the horizontal coordinates of points belonging to
$\delta$ are dense in that window.

## Proof

Choose a Cantor coordinate $x\in(l,r)$. Choose cap coordinates
$l<a<x<b<r$ outside both the Cantor set and the countable horizontal
projection of $H$. Then $C\cap[a,b]$ is a nonempty compact
zero-dimensional window. Its trace in the Cantor set is open, so the
window has [cardinality $\mathfrak c$](cantor-open-window-cardinality.md).

The inclusion of the open Cantor strip into $K$ is an open embedding.
Local density therefore pulls back to density on the chosen window and
height interval. Two uniformly constructed continuous graphs retain dense
exact traces in $\delta$ and avoid $H$; their heights occupy disjoint
subintervals of $(c,d)$. Extending the graphs across the gaps of the
window and joining their endpoints by vertical caps gives the required
curve. The cap coordinates avoid both $C$ and the horizontal projection
of $H$, so they create no unwanted intersections.

The interior and exterior of this curve both meet $K$: on any retained
fibre in the window, the midpoint between the two graph heights lies
inside, while height $-1$ lies outside. Their traces give a separation of
the complement of $J\cap K$. $\blacksquare$
