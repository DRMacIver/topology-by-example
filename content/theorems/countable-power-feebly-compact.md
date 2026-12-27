---
name: A space whose countable power is feebly compact is feebly compact
kind: transfer
operator: countable-power
clauses:
  - [~result.feebly-compact, arg1.feebly-compact]
status: lean
lean: TopologyByExample.FeeblyCompactSpace.of_power
---
## Statement

If $X^{\mathbb N}$ is [feebly compact](../properties/feebly-compact.md), then $X$ is feebly compact.

## Proof

The first projection is continuous and maps each constant sequence to its value.
Apply [preservation under continuous surjections](feebly-compact-dense-images.md). $\blacksquare$
