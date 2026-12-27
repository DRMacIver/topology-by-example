---
name: 'For KC spaces σ-compactness detects a $G_\delta$ point at infinity'
kind: general
concerns:
  properties: [kc-space, gdelta-points, sigma-compact]
status: lean
lean: TopologyByExample.isGδ_infty_iff_sigmaCompact
---
## Statement

If $X$ is a [KC space](../properties/kc-space.md), the singleton
$\{\infty\}$ is $G_\delta$ in the
[one-point compactification](../operators/one-point-compactification.md)
if and only if $X$ is [σ-compact](../properties/sigma-compact.md).

## Proof

Use the [closed compact cover criterion](one-point-compactification-gdelta-at-infinity.md).
Since every compact subset of $X$ is closed, the existence of such
a cover is exactly σ-compactness. $\blacksquare$
