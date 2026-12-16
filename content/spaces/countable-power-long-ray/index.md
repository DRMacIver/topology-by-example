---
name: Countable power of the long ray
construction:
  operator: countable-power
  args: [long-ray]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "ℕ → TopologyByExample.LongRay"
  module: TopologyByExample.Theorems.AlgebraicTopology.Bundle04
forms:
  subject: the countable power of the long ray
---
## Definition

The [countable power](../../operators/countable-power.md)
$L^{\mathbb N}$ of the [long ray](../long-ray/index.md)
with the product topology.

## Description

The power is [weakly contractible](weakly-contractible.md)
and [locally simply connected](locally-simply-connected.md).
Nevertheless, [no neighbourhood of a constant sequence contracts
in the power](semilocally-contractible.md).
