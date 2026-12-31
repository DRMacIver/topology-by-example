---
name: Extending a circle homeomorphism linearly near infinity
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.circle_extension
---
## Statement

Let $\sigma$ be a homeomorphism of the unit circle $S^1$ in the
complex plane. There is a homeomorphism $T$ of the plane with
$$
T|_{S^1}=\sigma,\qquad |T(z)|=|z|\quad(z\in\mathbb C),
$$
and an invertible real linear map $A$ with $T(z)=Az$ whenever
$|z|\ge2$.

## Proof

First rotate the values of $\sigma$ so that it fixes $1$.
The coordinate
$$
t\longmapsto\frac{t+i}{t-i}
$$
takes $\mathbb R$ homeomorphically onto $S^1\setminus\{1\}$,
so the circle map induces a homeomorphism $f$ of $\mathbb R$.
It is strictly monotone. If it is decreasing, conjugate each
output on the circle to replace $f$ by $-f$.

Interpolate the resulting increasing map linearly with the
identity. Each intermediate map is strictly increasing and onto.
The preimages of any bounded interval remain bounded uniformly
during the interpolation, since they lie between the outermost
preimages of its endpoints under the two original maps. Thus
fixing the missing point $1$ yields a jointly continuous family
of circle homeomorphisms.

Undo the reflection if used, then the rotation, throughout
the family. This gives a path $\sigma_s$ from $\sigma$ to the
restriction of a real linear isometry. On the circle of radius
$r>0$ use the map
$$
ru\longmapsto r\sigma_s(u),\qquad
s=\max(0,\min(r-1,1)).
$$
Fix zero. This is a continuous bijection of the plane which
preserves radii. The preimage of each
[compact](../properties/compact.md) set is closed and bounded,
so the map is a homeomorphism. $\blacksquare$
