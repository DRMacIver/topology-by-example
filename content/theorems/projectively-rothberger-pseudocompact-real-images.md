---
name: Pseudocompact subspaces of real images
kind: general
concerns: {properties: [projectively-rothberger, pseudocompact, countable]}
status: lean
lean: TopologyByExample.ProjectivelyRothberger.countable_range
---
## Statement

Suppose $X$ is [projectively Rothberger](../properties/projectively-rothberger.md), $Y$ is [pseudocompact](../properties/pseudocompact.md), and
$p:Y\to X$ and $g:X\to\mathbb R$ are continuous.
Then $g[p[Y]]$ is [countable](../properties/countable.md).

## Proof

As a [metrizable image of $Y$](pseudocompact-implies-projectively-sigma-compact.md),
the set $g[p[Y]]$ is compact. It lies in the Rothberger space
$g[X]$, which has $G_\delta$ points. Its
[compact subsets are countable](rothberger-gdelta-points-compact-sets-countable.md). $\blacksquare$
