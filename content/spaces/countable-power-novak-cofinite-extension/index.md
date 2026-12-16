---
name: Countable power of the cofinite extension of Novak's space
construction:
  operator: countable-power
  args: [novak-cofinite-extension]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.Spaces.NovakCofiniteExtension.Space"
  module: TopologyByExample.Operators.ConsolidatedPart03
forms:
  subject: the countable power of the cofinite extension of Novak's space
---
## Definition

The [countable power](../../operators/countable-power.md) $X^{\mathbb{N}}$ of the [cofinite extension of Novak's space](../novak-cofinite-extension/index.md) $X$.

## Description

Although the cofinite extension of Novak's space is countably compact and hence countably metacompact, its countable power is [not countably metacompact](countably-metacompact.md).
