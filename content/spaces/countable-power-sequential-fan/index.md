---
name: Countable power of the sequential fan
construction:
  operator: countable-power
  args: [sequential-fan]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.SequentialFan"
  module: TopologyByExample.Operators.ConsolidatedPart03
forms:
  subject: the countable power of the sequential fan
---
## Definition

The [countable power](../../operators/countable-power.md) $S_\omega^{\mathbb{N}}$ of the [sequential fan](../sequential-fan/index.md) $S_\omega$.

## Description

Although the sequential fan is [Fréchet–Urysohn](../sequential-fan/frechet-urysohn.md), its countable power is [not Fréchet–Urysohn](frechet-urysohn.md).
