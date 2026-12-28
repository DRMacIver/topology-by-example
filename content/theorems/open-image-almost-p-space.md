---
name: 'Open continuous images of almost P-spaces'
kind: general
concerns:
  properties: [almost-p-space]
status: lean
lean: TopologyByExample.AlmostPSpace.map
---
## Statement

For a continuous open surjection $f\colon X\to Y$, if $X$ is an
[almost P-space](../properties/almost-p-space.md), then so is $Y$.

## Proof

The preimage of a nonempty $G_\delta$ set is a nonempty $G_\delta$ set.
Take a nonempty open set inside it. Its image is nonempty and open,
and is contained in the original set. $\blacksquare$
