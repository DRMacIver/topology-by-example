---
name: Compact point closures from finite dimension and the fixed-point property
kind: implication
hypotheses: [finite-dimensional, fixed-point-property]
conclusion: compact-point-closures
status: lean
lean: TopologyByExample.Escape.fixed_points
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md) space with
the [fixed-point property](../properties/fixed-point-property.md) has
[compact point closures](../properties/compact-point-closures.md).

## Proof

The fixed-point property gives a [closed specialisation of each point](fixed-point-property-closed-specialization.md).
This [suffices in finite dimension](finite-dimensional-compact-point-closures.md).
$\blacksquare$
