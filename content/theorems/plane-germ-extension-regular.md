---
name: Extending a plane homeomorphism germ with regularity at a second point
kind: general
concerns: {properties: [locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.extend_germ
---
## Statement

Let $p,q$ be distinct points of the complex plane, and let $f$
be a homeomorphism from an open neighbourhood of $p$ onto an
open subset of the plane. There is a homeomorphism $H$ of the
whole plane agreeing with $f$ near $p$ and of class $C^2$ near
$q$, with invertible real derivative at $q$.

## Proof

By changing the source coordinates by a similarity, take $p=0$,
the closed unit disc $D$ inside the domain of $f$, and $|q|>2$.
The image $f(D)$ is compact with Jordan boundary $C=f(S^1)$
and nonempty interior. Thus it consists of $C$ and its inside.

Choose a conformal bijection $g$ from the open exterior of $D$
to the outside of $C$ taking infinity to infinity. It extends
homeomorphically over the boundary. Indeed, inverting about a
point inside $C$ reduces this to the Riemann mapping theorem
and [boundary correspondence for Jordan domains](conformal-jordan-extension.md),
with the image of infinity marked as the centre.

[Extend the circle map](circle-extension-linear-outside.md)
$g^{-1}f|_{S^1}$ to a radius-preserving homeomorphism $T$ of the
plane, linear from radius two onwards. Use $f$ on $D$ and $gT$
on the closed exterior. They agree on the common circle and
match the two sides homeomorphically, so they give a plane
homeomorphism. Near $q$ it is a holomorphic injection composed
with an invertible real linear map. Since a holomorphic injection
has nonvanishing derivative, this gives the required regularity.
$\blacksquare$
