---
name: 'Inducing surjections preserve and reflect the almost P property'
kind: general
concerns:
  properties: [almost-p-space]
status: lean
lean: TopologyByExample.AlmostPSpace.induced_iff
---
## Statement

Let $f\colon X\to Y$ be a surjection. Suppose the open sets of $X$
are precisely the inverse images of open sets of $Y$. Then $X$ is
[an almost P-space](../properties/almost-p-space.md) if and only if $Y$ is an almost P-space.

## Proof

Inverse images commute with countable intersections, so the $G_\delta$
sets in $X$ are precisely the inverse images of $G_\delta$ sets in $Y$.
Surjectivity preserves nonemptiness under inverse images, and the
description of the open sets shows that interior commutes with inverse
images.

If $f^{-1}(G)$ is nonempty with empty interior, then $G$ is nonempty
with empty interior, and conversely. Thus a $G_\delta$ set violating
the almost P property in one space gives such a set in the other. $\blacksquare$
