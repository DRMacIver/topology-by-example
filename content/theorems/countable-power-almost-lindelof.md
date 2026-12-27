---
name: A space whose countable power is almost Lindelöf is almost Lindelöf
kind: transfer
operator: countable-power
clauses:
  - [~result.almost-lindelof, arg1.almost-lindelof]
status: lean
lean: TopologyByExample.AlmostLindelofSpace.of_power
---
## Statement

If $X^{\mathbb N}$ is [almost Lindelöf](../properties/almost-lindelof.md), then $X$ is almost Lindelöf.

## Proof

The first projection is continuous and maps each constant sequence to its value.
Apply [preservation under continuous surjections](almost-lindelof-continuous-images.md). $\blacksquare$
