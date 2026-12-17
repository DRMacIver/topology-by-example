---
name: Countable power of the line with two origins
construction:
  operator: countable-power
  args: [line-two-origins]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.LineWithOrigins Bool"
  module: TopologyByExample.Theorems.OpenProblemSpaceProperties
forms:
  subject: the countable power of the line with two origins
---
## Definition

The [countable power](../../operators/countable-power.md) $L^{\mathbb{N}}$ of the [line with two origins](../line-two-origins/index.md), endowed with the product topology.

## Description

Although the line with two origins is not injectively path connected (there is no injective continuous path between its two origins), its countable power is injectively path connected, showing that countable powers do not reflect injective path connectedness.
