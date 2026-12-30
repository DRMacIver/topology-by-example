---
name: Shrinking in spaces of cardinality ℵ₁
kind: implication
hypotheses: [countable-tightness, countably-metacompact, normal-hausdorff, countable-extent, cardinality-aleph-one]
conclusion: shrinking
status: lean
lean: TopologyByExample.ChartShrinking.aleph_one
---
## Statement

Every [normal Hausdorff](../properties/normal-hausdorff.md),
[countably metacompact](../properties/countably-metacompact.md) space
of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
with [countable tightness](../properties/countable-tightness.md) and
[countable extent](../properties/countable-extent.md) is
[shrinking](../properties/shrinking.md).

## Proof

In a normal space countable metacompactness
[implies countable paracompactness](normal-countably-metacompact-implies-countably-paracompact.md).
The singletons form an $\aleph_1$-sized cover by Lindelöf subspaces, so the
[Lindelöf cover criterion](countable-tightness-lindelof-cover-shrinking.md)
applies. $\blacksquare$
