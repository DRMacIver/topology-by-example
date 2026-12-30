---
name: Shrinking in a countable union of countably compact sets
kind: general
concerns: {properties: [countably-compact, sequential, normal-hausdorff, shrinking]}
status: lean
lean: TopologyByExample.ChartShrinking.sigma_shrinking
---
## Statement

Suppose a [sequential](../properties/sequential.md)
[normal Hausdorff](../properties/normal-hausdorff.md) space $X$
is the union of countably many
[countably compact](../properties/countably-compact.md) subspaces.
If $X$ is also the union of at most $\aleph_1$ Lindelöf subspaces,
then it is [shrinking](../properties/shrinking.md).

## Proof

The countably compact sets are [closed](t2-sequential-implies-strongly-kc.md).
Their countable cover gives both
[countable metacompactness](closed-countably-compact-cover.md)
and [countable extent](countable-countably-compact-cover-implies-countable-extent.md).
Normality upgrades [countable metacompactness to countable paracompactness](normal-countably-metacompact-implies-countably-paracompact.md).
Since [sequential spaces have countable tightness](sequential-implies-countable-tightness.md),
the [Lindelöf cover criterion](countable-tightness-lindelof-cover-shrinking.md)
applies. $\blacksquare$
