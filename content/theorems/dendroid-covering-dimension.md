---
name: The covering dimension of a dendroid
kind: general
concerns:
  properties: [dim-at-most-one, arc-connected, compact, metrizable]
status: lean
lean: TopologyByExample.Dendroids.covering_dimension
---
## Statement

Every [dendroid](dendroid-endpoints-exist.md) has covering
dimension at most one.

## Proof

In a finite open cover shrink three members $U,V,W$ at a time to
eliminate their triple intersection. Only the closed set $Z$ missed
by the remaining members needs to stay covered by these three.

On the circle $\mathbb R/30\mathbb Z$ mark $0,10,20$ for $U,V,W$
respectively. At every point of $X$ allow the open arc of radius
one about each mark whose set contains the point, together with
the shorter interval between any two available marks. The
constraints are open since an available mark or pair remains
available nearby. On $D=Z\setminus(U\cap V\cap W)$ they form
a single open interval of width at most $12$ modulo $30$, so [periodic selection](dendroid-periodic-selection.md)
gives a continuous real function satisfying them on $D$.

Intersect each of the three sets with the inverse image of the
open arc of radius six about its mark. These arcs cover the circle
without a triple intersection. On $D$ at least one available mark
is within six of the selected value modulo $30$. On $Z\setminus D$
every mark is available. Thus the shrinking still covers $Z$.
Repeat for every triple. $\blacksquare$
