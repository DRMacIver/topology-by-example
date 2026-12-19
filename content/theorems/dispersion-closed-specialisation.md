---
name: Closed specialisations from countable dispersion
kind: general
concerns:
  properties: [has-countable-dispersion-set, countably-metacompact, t0]
status: lean
lean: TopologyByExample.DispersionMinimal.closedPoint
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [T₀](../properties/t0.md), then every point of $X$
specialises to a [closed point](../properties/has-closed-point.md).

## Proof

Every point closure contains a
[closed indistinguishability class](dispersion-minimal-closed-classes.md).
By T₀ this class is a singleton. $\blacksquare$
