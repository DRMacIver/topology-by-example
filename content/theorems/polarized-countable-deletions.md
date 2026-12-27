---
name: 'Polarized partitions after countable deletions'
kind: general
concerns:
  properties: [sigma-compact, strategically-k-menger]
status: lean
lean: TopologyByExample.PolarizedCovers.deletion
---
## Statement

For every [$\sigma$-compact](../properties/sigma-compact.md) space
$X$, the [countable-deletion refinement](../families/countable-deletions/index.md)
of $X$ has the [polarized partition relation](polarized-omega-covers.md)
for $\omega$-covers.

## Proof

The refined space admits a
[winning strategy for the $k$-Menger game](../families/countable-deletions/values/strategically-k-menger.md).
Apply the [compact-cover strategy criterion](polarized-compact-strategy.md). $\blacksquare$
