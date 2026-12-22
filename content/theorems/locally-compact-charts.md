---
name: 'Charts in a locally compact space give local compactness'
kind: general
concerns:
  properties: [locally-compact, locally-half-line]
status: lean
lean: TopologyByExample.LocalModels.Charts.locally_compact
---
## Statement

Suppose each point of $X$ has an open neighbourhood homeomorphic to an open subset of a
locally compact space $M$. Then $X$ is [locally
compact](../properties/locally-compact.md).

## Proof

Intersect a given neighbourhood of $x$ with a chart domain at $x$. The image is a
neighbourhood of the image of $x$ in $M$ since the chart image is open. Choose a compact
neighbourhood inside it. Its inverse image under the chart is a compact neighbourhood of
$x$ inside the given one. $\blacksquare$
