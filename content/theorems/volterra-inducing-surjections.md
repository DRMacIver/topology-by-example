---
name: 'Inducing surjections preserve and reflect the Volterra property'
kind: general
concerns:
  properties: [volterra]
status: lean
lean: TopologyByExample.VolterraSpace.induced_iff
---
## Statement

Let $f\colon X\to Y$ be a surjection. Suppose the open sets of $X$
are precisely the inverse images of open sets of $Y$. Then $X$ is
[Volterra](../properties/volterra.md) if and only if $Y$ is Volterra.

## Proof

Inverse images commute with countable intersections, so the $G_\delta$
sets in $X$ are precisely the inverse images of $G_\delta$ sets in $Y$.
Surjectivity preserves nonemptiness under inverse images.

A set $A$ is dense in $Y$ precisely when $f^{-1}(A)$ is dense in $X$,
since inverse images preserve nonempty intersections. Apply this to
a pair of $G_\delta$ sets and their intersection. $\blacksquare$
