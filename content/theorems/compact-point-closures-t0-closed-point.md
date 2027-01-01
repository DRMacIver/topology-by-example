---
name: 'A closed point in a nonempty $T_0$ space with compact point closures'
kind: implication
hypotheses: [compact-point-closures, t0, '~empty-space-property']
conclusion: has-closed-point
status: lean
lean: TopologyByExample.CompactPointClosures.hasClosedPoint
---
## Statement

Every [nonempty](../properties/empty-space-property.md)
[$T_0$](../properties/t0.md) space with
[compact point closures](../properties/compact-point-closures.md)
has a [closed point](../properties/has-closed-point.md).

## Proof

Choose a point. Its closure
[contains a closed point](compact-point-closures-closed-specialisations.md). $\blacksquare$
