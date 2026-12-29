---
name: Moving a diagonal off a plane set while fixing its two continuations
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Ramp.detour
---
## Statement

Put $I=[0,1]$ and $B=I^2\times[-1,1]$. Let $D$ be a
[compact](../properties/compact.md) subset of
$\mathbb R^2\times\{0\}$ with empty interior in the plane.
Let $J$ be a homeomorphism of $\mathbb R^3$ such that
$a=(0,0,0)$ and $b=(1,1,0)$ lie outside $J(D)$.

For every open set $O$ containing $B$ there is a homeomorphism
$g$ of $\mathbb R^3$, supported in a compact subset of $O$ and
given by [finitely many affine formulas](finite-affine-shear.md),
such that $g(t,t,0)\notin J(D)$ for $t\in I$ and $g$ fixes
pointwise the rays
$$
\{(x,0,0):x\le 0\},\qquad \{(x,1,0):x\ge 1\}.
$$

## Proof

Use the [confined shear](finite-affine-shear.md) with vector
$(1,-1,0)$ and speed
$$
s(x,y,z)=\max\{0,\min(u,1-u)\},\qquad u=(x+y)/2.
$$
This speed is constant along the direction of motion and zero
on both rays. The full displacement of the diagonal takes
$(t,t,0)$ to $(2t,0,0)$ for $t\le 1/2$ and to $(1,2t-1,0)$ for
$t\ge 1/2$. The tracks stay inside $B$, so the shear can be
supported in a compact subset of $O$.

The resulting path $P$ runs from $a$ to $b$ via $(1,0,0)$.
The path $Q$ via $(0,1,0)$ meets $P$ only at the endpoints.
Their union lies in a single connected component $S$ of the
frontier of $B$. By the [box construction](cubical-wall-boxes.md)
with one box and the identity coordinates, $S$ is a cubical wall
of Euler characteristic two.

Remove the two closed rays from $O$. This still leaves an open
set containing $S\setminus\{a,b\}$, since the rays meet $B$ only
at their endpoints. The [two paths on the wall](cubical-wall-sparse-track.md)
therefore give a homeomorphism supported in a compact subset of
this open set, given by finitely many affine formulas, sending
$P$ off $J(D)$. Compose it after the shear. $\blacksquare$
