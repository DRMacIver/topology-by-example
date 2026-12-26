---
name: An isolated point yields a closed point under quasi-regularity
kind: implication
hypotheses: [has-isolated-point, quasi-regular]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.QuasiRegularSpace.hasClosedPoint
---
## Statement

A [quasi-regular](../properties/quasi-regular.md) space with an
[isolated point](../properties/has-isolated-point.md) has a [closed point](../properties/has-closed-point.md).

## Proof

The isolated point itself is [closed](quasi-regular-clopen-singletons.md). $\blacksquare$
