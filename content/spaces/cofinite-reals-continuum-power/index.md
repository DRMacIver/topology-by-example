---
name: Continuum power of the cofinite real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "ℝ → CofiniteTopology ℝ"
  module: TopologyByExample.Theorems.CofinitePowerArcs
forms:
  subject: the continuum power of the cofinite real line
---
## Definition

Give the set of all functions $\mathbb R\to\mathbb R$ the product
topology with one copy of the [cofinite real line](../cofinite-reals/index.md)
at each coordinate. A basic neighbourhood requires the function to
avoid a prescribed finite set of values at each of finitely many
coordinates.

## Description

The basic neighbourhoods are [compact](compact-open-basis.md)
and [arc connected](locally-arc-connected.md). The space fails
[countable tightness](countable-tightness.md).
