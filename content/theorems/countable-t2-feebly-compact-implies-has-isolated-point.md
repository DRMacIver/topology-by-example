---
name: Nonempty countable Hausdorff feebly compact spaces have isolated points
kind: implication
conditions: [nonempty]
hypotheses: [countable, t2, feebly-compact]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.FeeblyCompactSpace.isolated
---
## Statement

Every nonempty [countable](../properties/countable.md) [Hausdorff](../properties/t2.md)
[feebly compact](../properties/feebly-compact.md) space
[has an isolated point](../properties/has-isolated-point.md).

## Proof

The [isolated points are dense](countable-hausdorff-feebly-compact-dense-isolated.md),
so they meet the whole space since it is nonempty. $\blacksquare$
