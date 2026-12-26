---
name: 'Feeble compactness of a countable power'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.feebly-compact, ~arg1.weakly-locally-compact, result.feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.power_of_weaklyLocallyCompact
lean_proof: "fun h k ↦ by let := k; exact TopologyByExample.FeeblyCompactSpace.power_of_weaklyLocallyCompact h"
---
## Statement

If $X$ is [feebly compact](../properties/feebly-compact.md) and
[weakly locally compact](../properties/weakly-locally-compact.md),
then $X^{\mathbb N}$ is feebly compact.

## Proof

Apply the [countable product theorem](feebly-compact-weakly-locally-compact-countable-products.md)
with each factor equal to $X$. $\blacksquare$
