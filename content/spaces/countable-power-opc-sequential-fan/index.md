---
name: Countable power of the one-point compactification of the sequential fan
construction:
  operator: countable-power
  args: [opc-sequential-fan]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → OnePoint TopologyByExample.SequentialFan"
  module: TopologyByExample.Operators.ConsolidatedPart03
forms:
  subject: the countable power of the one-point compactification of the sequential fan
---
## Definition

The [countable power](../../operators/countable-power.md) $(X^*)^{\mathbb{N}}$ of the [one-point compactification of the sequential fan](../opc-sequential-fan/index.md) $X^*$.

## Description

Although $X^*$ is a [KC space](../opc-sequential-fan/kc-space.md), it is compact and not Hausdorff, so it does not have KC square, and its countable power is [not KC](kc-space.md).
