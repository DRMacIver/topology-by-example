---
name: Countable power of the pseudo-arc
construction:
  operator: countable-power
  args: [pseudo-arc]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.PseudoArcConstruction.Space"
  module: TopologyByExample.Theorems.OpenProblemSpaceProperties
forms:
  subject: the countable power of the pseudo-arc
---
## Definition

The [countable power](../../operators/countable-power.md) $P^{\mathbb{N}}$ of the [pseudo-arc](../pseudo-arc/index.md) $P$, endowed with the product topology.

## Description

Because the pseudo-arc is compact, metrizable, and totally path disconnected, its countable power is a compact, metrizable, totally path disconnected space that nevertheless fails to be weakly infinite-dimensional.
