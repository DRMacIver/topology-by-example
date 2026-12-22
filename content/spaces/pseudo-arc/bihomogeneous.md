---
value: true
status: lean
lean: TopologyByExample.PseudoArcConstruction.bihomogeneousSpace
---

Let $P$ be the pseudo-arc and $x \ne y$ points of it. The *composant* of a point
is the union of all proper subcontinua that contain it.

Suppose first that $y$ is not in the composant of $x$; then $x$ is not in the
composant of $y$. So both $(x, y)$ and $(y, x)$ are pairs of points in different
composants, and
[some self-homeomorphism of $P$ carries the first pair to the second](homogeneous.md).

Suppose now that $y$ is in the composant of $x$. Since $P$ is
[hereditarily indecomposable](results/hereditarily-indecomposable.md), there is a
point $z$ outside that composant, and any two intersecting subcontinua of $P$ are
nested. Hence there is a smallest subcontinuum $K$ containing $x$ and $y$, and it
is proper. No proper subcontinuum of $K$ contains both points, so inside $K$ the
point $y$ is not in the composant of $x$.

The pseudo-arc has the following extension property: a homeomorphism between
proper subcontinua (single points included) extends to a self-homeomorphism of the whole space which, in
addition, takes one further point to a prescribed point, both of these lying
outside the composants of the respective subcontinua. The space $K$ is itself a
pseudo-arc. Applied in $K$ to the map $\{x\} \to \{y\}$, with $y$ sent to $x$,
this gives a self-homeomorphism $g$ of $K$ interchanging $x$ and $y$.
Applied in $P$ to $g : K \to K$, with $z$ sent to $z$, it gives a
self-homeomorphism of $P$ that extends $g$. $\blacksquare$
