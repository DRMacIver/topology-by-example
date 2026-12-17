---
name: Countable power of the two-point indiscrete space
construction:
  operator: countable-power
  args: [indiscrete-pair]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → WithTopology Bool ⊤"
  module: TopologyByExample.Operators.CorePowerTransfers
forms:
  subject: the countable power of the two-point indiscrete space
---
## Definition

The [countable power](../../operators/countable-power.md) $X^{\mathbb{N}}$ of the [two-point indiscrete space](../indiscrete-pair/index.md) $X = \{0, 1\}$.

## Description

Although the two-point indiscrete space has only two points and is not locally injectively path connected, its countable power is an indiscrete space of cardinality $\mathfrak{c}$ and is therefore [locally injectively path connected](locally-injectively-path-connected.md). Thus local injective path connectedness is not reflected by countable powers.
