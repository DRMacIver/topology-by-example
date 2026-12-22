---
name: Compact double power star
aliases: []
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.CompactDoublePowerStar.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.CompactDoublePowerStar.nontrivial
lean:
  type: TopologyByExample.CompactDoublePowerStar.Space
  module: TopologyByExample.Spaces.CompactDoublePowerStar
forms:
  subject: the compact double power star
---
## Definition

Give $D=\mathcal P(\mathcal P(\mathbb R))$ the discrete topology. The **compact
double power star** is the one-point compactification of $D\times(0,1]$.
The added point $\infty$ is the apex. Each ray $\{d\}\times(0,1]$ approaches
the apex as the second coordinate tends to zero.

## Description

Like the [compact supercontinuum star](../compact-supercontinuum-star/index.md),
this star is [connected](connected.md) and [locally path connected](locally-path-connected.md).
Its rays alone have [more than $2^{\mathfrak c}$ distinct tips](cardinality-at-most-2-to-c.md).
