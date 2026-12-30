---
name: 'Plane sets with a countable dispersion set are Suslinian'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.PlanarLipschitz.suslinian_of_dispersion
---
## Statement

Every subset of the plane having a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is [Suslinian](planar-suslinian-fixed-point.md).

## Proof

Let $K$ be such a set and $D$ a countable dispersion set in $K$. Every
nondegenerate compact connected subset of $K$ meets $D$, since
$K\setminus D$ is totally disconnected. Choosing a point of $D$
in each member of a pairwise disjoint family of such subsets gives
an injection into $D$. $\blacksquare$
