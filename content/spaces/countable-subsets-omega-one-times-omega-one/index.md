---
name: Countable subsets of ω₁ times ω₁
aliases: []
construction:
  operator: product
  args: [countable-subsets-omega-one, omega-one]
lean:
  type: "TopologyByExample.CountableSubsetsOmegaOne × TopologyByExample.OmegaOne"
  module: TopologyByExample.Spaces.CountableSubsetsOmegaOne
forms:
  subject: the product of the space of countable subsets of ω₁ with ω₁
---
## Definition

The product of the [space of countable subsets of ω₁](../countable-subsets-omega-one/index.md)
and the [first uncountable ordinal](../omega-one/index.md) $\omega_1$, with the product topology.

## Description

Both factors are countably metacompact ([the first](../countable-subsets-omega-one/countably-metacompact.md);
the second is [ω-bounded](../omega-one/omega-bounded.md), hence countably compact), but the product is
[not countably metacompact](countably-metacompact.md).
