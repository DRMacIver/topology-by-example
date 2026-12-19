---
name: Covering C-scattered spaces by countably many compact sets
kind: general
concerns:
  properties: [countably-metacompact, lindelof, sigma-compact]
status: lean
lean: TopologyByExample.CScattered.sigmaCompact
---
## Statement

Let $X$ be [countably metacompact](../properties/countably-metacompact.md)
and [Lindelöf](../properties/lindelof.md). Suppose that every compact
subset of $X$ is a $G_\delta$ and that $X$ is $C$-scattered, meaning
that every nonempty closed set has a nonempty relatively open part
with compact closure. Then $X$ is
[σ-compact](../properties/sigma-compact.md).

## Proof

The family of compact subsets consists of $G_\delta$ sets. Every
nonempty closed set has a nonempty relatively open part contained
in one of them, namely its compact closure. Thus
[countably many compact subsets cover $X$](countably-metacompact-lindelof-gdelta-pieces.md).
$\blacksquare$
