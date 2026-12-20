---
name: A contracted free resolution on marked singular simplices
kind: general
concerns:
  properties: [aspherical, path-connected, torsion-free-homology]
status: lean
lean: TopologyByExample.AveragedCones.marked_resolution
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md)
[aspherical](../properties/aspherical.md) space, $x\in X$ and
$G=\pi_1(X,x)$. There is a free resolution of the trivial
$\mathbb ZG$-module $\mathbb Z$ with an integral contraction
whose coinvariant complex is the ordinary singular chain complex
of $X$ over $\mathbb Z$. Taking coinvariants means identifying
each chain with all its translates, with the augmentation omitted.

## Proof

Mark a singular simplex by a path class from $x$ to one vertex,
relative to endpoints. Continue it to each point along the image
of any path in the simplex from the chosen vertex. Convexity makes
the resulting classes independent of the paths chosen. They can
be recovered from the class at any vertex by the same rule. Thus
each face inherits a mark, and restriction to any face gives a
bijection on possible marks.

Take the free abelian groups on marked simplices with the alternating
face boundary and the coefficient sum as augmentation. Restrictions
to common faces agree, so the boundary squares to zero. With loop
multiplication given by composition, let $g\in G$ act by prepending
$g^{-1}$ to each path class. This commutes with taking faces and is
free and transitive on the markings of each simplex, since two
paths to the same point differ by a unique loop class at $x$.
Thus one lift per simplex gives a free $\mathbb ZG$-basis.
Forgetting marks identifies the coinvariants with singular chains.

Let $o$ denote $x$ marked by the constant path. Cone each marked
vertex to an edge starting at $o$ by taking a representative of its
mark and prescribing the terminal mark. For each marked edge these
two paths and the edge bound a triangle by the marking rule. Fill
it and use the mark determined by its base.

Continue by induction. Use the given simplex as face zero of its
cone, and the cones already chosen on its faces for all other
faces in order. The prescriptions agree on common faces by the
cone rule in lower dimensions. In dimension $j\ge 2$ this gives a
map from a $j$-sphere, which extends by asphericity. The mark on
the base determines the mark on the filling, and on each side
it agrees with the prescribed mark at a vertex of the base.

Extending the cone operator $s$ linearly now gives
$\partial s+s\partial=1$ in positive degrees by cancellation
of the side terms. In degree zero $\partial sz=z-\varepsilon(z)o$,
where $\varepsilon$ is the augmentation. Since $\varepsilon(o)=1$,
this proves exactness. $\blacksquare$
