---
name: 'Continuous open maps preserve the weak Volterra property'
kind: general
concerns:
  properties: [weakly-volterra]
status: lean
lean: TopologyByExample.WeaklyVolterraSpace.map
---
## Statement

If $f\colon X\to Y$ is continuous and open and $X$ is
[weakly Volterra](../properties/weakly-volterra.md), then $Y$ is
weakly Volterra.

## Proof

Every dense $G_\delta$ set has $G_\delta$ preimage by continuity.
That preimage is dense because each nonempty open set in $X$ has
nonempty open image. Given two dense $G_\delta$ sets in $Y$, a point
common to their preimages maps into their intersection. $\blacksquare$
