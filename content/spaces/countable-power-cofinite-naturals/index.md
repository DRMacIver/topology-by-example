---
name: Countable power of the cofinite topology on the natural numbers
construction:
  operator: countable-power
  args: [cofinite-naturals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "ℕ → CofiniteTopology ℕ"
  module: TopologyByExample.Theorems.OpenProblemSpaceProperties
forms:
  subject: the countable power of the cofinite topology on the natural numbers
---
## Definition

The [countable power](../../operators/countable-power.md) $X^{\mathbb{N}}$ of the [cofinite topology on a countably infinite set](../cofinite-naturals/index.md), endowed with the product topology.

## Description

Although the cofinite topology on $\mathbb{N}$ is coherent, its countable power is not coherent: it admits two compact saturated subsets whose intersection is not compact.
