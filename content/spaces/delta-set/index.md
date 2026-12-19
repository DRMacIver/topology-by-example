---
name: A δ-set without the γ property
requires: [ch]
construction: base
lean:
  type: TopologyByExample.DeltaExample.DeltaSet required_pos_ch
  module: TopologyByExample.Spaces.DeltaSet
forms:
  subject: the δ-set without the γ property
references:
  - source: bardyla-supina-zdomskyy-functional
    locator: Theorem 3.1
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Fix a
[subset $D$ of the real line](../../theorems/delta-not-gamma-ch.md)
with the [Gerlits–Nagy $\delta$ property](../../theorems/gerlits-nagy-delta.md)
and without the [$\gamma$ property](../../theorems/gamma-cover-diagonal-selection.md).
Give $D$ its subspace topology.

## Description

The space is [uncountable](countable.md), [metrizable](metrizable.md)
and [second countable](second-countable.md). Its
[space of continuous real functions](../cp-delta-set/index.md)
separates the Pytkeev and Fréchet–Urysohn properties.
