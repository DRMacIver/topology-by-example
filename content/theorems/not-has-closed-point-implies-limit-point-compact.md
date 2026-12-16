---
name: 'Spaces without closed points are limit point compact'
kind: implication
hypotheses: [~has-closed-point]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.limitPointCompact_of_no_closed_point
cross_ids:
  pi-base: [T000789]
---
## Statement

Every space without a [closed point](../properties/has-closed-point.md) is [limit point compact](../properties/limit-point-compact.md).

## Proof

An infinite subset without a limit point would be closed and discrete.
Each of its points would then be closed in the subset and hence in the
whole space, a contradiction. $\blacksquare$
