---
name: Continuous images preserve Hurewicz finite powers
kind: general
concerns: {properties: [omega-hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.image
---
## Statement

If $X$ is [Hurewicz in all finite powers](../properties/omega-hurewicz.md)
and $f:X\to Y$ is a continuous surjection, then $Y$ is Hurewicz in all finite powers.

## Proof

For every $k$, applying $f$ coordinate by coordinate gives a continuous
surjection $X^k\to Y^k$. Use [preservation of the Hurewicz property](hurewicz-continuous-images.md). $\blacksquare$
