---
name: 'Inducing surjections preserve and reflect the weak Volterra property'
kind: general
concerns:
  properties: [weakly-volterra]
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.induced_iff
---
## Statement

Let $f\colon X\to Y$ be a surjection. Suppose the open sets of $X$
are precisely the inverse images of open sets of $Y$. Then $X$ is
[weakly Volterra](../properties/weakly-volterra.md) if and only if $Y$ is weakly Volterra.

## Proof

Inverse images commute with countable intersections, so the $G_\delta$
sets in $X$ are precisely the inverse images of $G_\delta$ sets in $Y$.
Surjectivity preserves nonemptiness under inverse images.

The inverse image of a set is dense precisely when the set is dense,
by testing against the corresponding open sets. Since $f$ is onto,
a pair of sets is disjoint precisely when their inverse images are
disjoint. The equivalence follows. $\blacksquare$
