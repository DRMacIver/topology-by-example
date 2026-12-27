---
name: 'Countable clopen algebras of countable powers of compact spaces'
kind: transfer
operator: countable-power
clauses:
  - [~arg1.compact, ~arg1.countably-many-clopen-sets, result.countably-many-clopen-sets]
status: lean
lean: TopologyByExample.Cardinals.countable_clopens_power
lean_proof: >-
  fun _ _ ↦ TopologyByExample.Cardinals.countable_clopens_power X
---
## Statement

If $X$ is [compact](../properties/compact.md) and has
[countably many clopen sets](../properties/countably-many-clopen-sets.md),
then $X^{\mathbb N}$ has countably many clopen sets.

## Proof

The [clopen count of the power](clopen-count-countable-power.md)
equals that of $X$. $\blacksquare$
