---
name: Countable metacompactness passes from an interval fan to its base
kind: transfer
operator: interval-fan
clauses:
  - [~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.IntervalFan.base_countablyMetacompact
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.IntervalFan.base_countablyMetacompact"
---
## Statement

If the [interval fan](../operators/interval-fan.md) $F(X)$ is
[countably metacompact](../properties/countably-metacompact.md),
then so is $X$.

## Proof

The [base is closed](interval-fan-base.md). Extend a countable open
cover of the base to the fan by taking open representatives and adding
the complement of the base. A point-finite open refinement restricts to
one on the base after discarding empty sets. $\blacksquare$
