---
name: Countable power of the real cofinite fan
construction:
  operator: countable-power
  args: [real-cofinite-fan]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.CorePowerTransfers.RealCofiniteFan"
  module: TopologyByExample.Operators.CorePowerTransfers
forms:
  subject: the countable power of the real cofinite fan
---
## Definition

The [countable power](../../operators/countable-power.md) $X^{\mathbb{N}}$ of the [real cofinite fan](../real-cofinite-fan/index.md) $X$.

## Description

Although the real cofinite fan is [Fréchet–Urysohn](../real-cofinite-fan/frechet-urysohn.md), [sequential](../real-cofinite-fan/sequential.md), and of [countable tightness](../real-cofinite-fan/countable-tightness.md), its countable power has [not countable tightness](countable-tightness.md), and is therefore [not sequential](sequential.md) and [not Fréchet–Urysohn](frechet-urysohn.md).
