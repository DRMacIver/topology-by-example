---
name: "Positive-height Cantor dispersion cone"
construction: base
lean:
  type: TopologyByExample.PositiveDispersionCantor
  module: TopologyByExample.Spaces.PositiveDispersionCantor
forms:
  subject: the positive-height Cantor dispersion cone
---
## Definition

Let $h$ be the height map on the [compactified Cantor-fibre dispersion space](../compact-dispersion-cantor/index.md) $X$. The **positive-height Cantor dispersion cone** is the subspace $\{x \in X : h(x) > 0\}$, which is open since $h$ is continuous. It contains the apex $p$, which has height $1$.

## Description

The positive-height Cantor dispersion cone [has a dispersion point](has-dispersion-point.md) (the apex), is [$\sigma$-compact](sigma-compact.md) and [weakly locally compact](weakly-locally-compact.md), and is [not pseudocompact](pseudocompact.md).
