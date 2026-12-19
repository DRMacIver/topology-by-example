---
name: Moving points inside the component of a fixed point
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, has-cut-point, strongly-2-homogeneous]
status: lean
lean: TopologyByExample.HomogeneousCut.move_inside
---
## Statement

In a separable [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space let $C$ be the component of $p$. Suppose that if $C$ has a
[cut point](../properties/has-cut-point.md), then $C$ is
[strongly $2$-homogeneous](../properties/strongly-2-homogeneous.md).
Any two points of $C\setminus\{p\}$ can be matched by a homeomorphism
of the whole space fixing $p$.

## Proof

When $C\setminus\{p\}$ is connected apply the
[finite stabiliser result](separable-cdh-finite-motions.md).
Otherwise $p$ is a cut point of $C$, so a homeomorphism of $C$
can take $(p,x)$ to $(p,y)$ for any $x,y\in C\setminus\{p\}$.
The component is [clopen](separable-cdh-clopen-components.md), so
extend the homeomorphism by the identity. $\blacksquare$
