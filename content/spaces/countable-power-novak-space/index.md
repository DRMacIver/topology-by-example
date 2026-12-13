---
name: Countable power of Novak's space
construction:
  operator: countable-power
  args: [novak-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.NovakSpace.Carrier"
  module: TopologyByExample.Operators.CorePowerTransfers
forms:
  subject: the countable power of Novak's space
---
## Definition

The [countable power](../../operators/countable-power.md) $X^{\mathbb{N}}$ of [Novak's space](../novak-space/index.md) $X$.

## Description

Novak's space is [countably compact](../novak-space/countably-compact.md), hence limit-point compact and pseudocompact, yet its countable power is [not pseudocompact](pseudocompact.md), [not countably compact](countably-compact.md), and [not limit-point compact](limit-point-compact.md).
