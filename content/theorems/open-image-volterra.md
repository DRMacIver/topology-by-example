---
name: 'Continuous open maps with dense range preserve the Volterra property'
kind: general
concerns:
  properties: [volterra]
status: lean
lean: TopologyByExample.VolterraSpace.map
---
## Statement

Let $f\colon X\to Y$ be continuous and open with dense range. If $X$ is
[Volterra](../properties/volterra.md), then $Y$ is Volterra.

## Proof

Continuity preserves $G_\delta$ sets under inverse images, and openness
preserves density under inverse images. Thus the preimages of any two
dense $G_\delta$ sets have dense intersection in $X$. Every nonempty
open subset of $Y$ has nonempty open preimage by density of the range,
so meets the intersection of the original sets. $\blacksquare$
