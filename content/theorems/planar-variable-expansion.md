---
name: 'A fixed-point-free plane map separates some overlapping discs for every assignment of small radii'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.variable_expansion
---
## Statement

Let $f$ be a continuous fixed-point-free self-map of a nonempty plane
[continuum](../properties/continuum-space.md) $K$ with
[connected](../properties/connected.md) complement.

There exist $a,R>0$ such that for **every** function
$r:K\to(0,R]$ there are $x,y\in K$ with
$$
 |x-y|<r(x)+r(y),\qquad
 |f(x)-f(y)|\ge r(f(x))+r(f(y)).
$$
Moreover, no connected subset of $K$ containing both images lies
in the open $a$-ball about either image. The assignment $r$ can be
discontinuous and have infimum zero.

## Proof

Take $R$ from the [displacement estimate](planar-displacement-scale.md)
and $a$ equal to half the displacement scale there. Thus $3R<a$.
Use the [cover by discs](planar-cover-detours.md)
$V_x=B(x,r(x))$ with $U=\bigcup_{x\in K}V_x$. This gives an
overlapping pair for which the two images cannot be joined in $U$
within distance $a$ of either image.

If the discs at the images overlapped, their union would be contained
in $U\cap B(f(x),a)$, since each radius is at most $R$ and the
centres would be less than $2R$ apart. The union would give a path
between the centres. Hence the image discs are disjoint.

A connected subset of $K$ containing both images within one of the
specified balls would lie in a single component of the intersection
of that ball with $U$. Each such component is path connected, as it
is a component of an open subset of the plane. This too would give
a forbidden path. $\blacksquare$
