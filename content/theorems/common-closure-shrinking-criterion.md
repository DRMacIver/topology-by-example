---
name: An exact size test for shrinking under the common closure condition
kind: general
concerns: {properties: [shrinking, locally-countable, countably-metacompact, normal-hausdorff, countable-extent]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.shrinking_iff
---
## Statement

Let $X$ be [locally countable](../properties/locally-countable.md),
[normal Hausdorff](../properties/normal-hausdorff.md) and
[countably metacompact](../properties/countably-metacompact.md).
If some injection of $X$ into a second-countable space satisfies
the [common closure condition](common-closure-countable-intersections.md),
then $X$ is [shrinking](../properties/shrinking.md) exactly when
$|X|\leq\aleph_1$.

## Proof

The [increasing cover argument](common-closure-shrinking-cardinality.md)
gives necessity. Conversely, local countability gives countable
tightness by intersecting a closure witness with a countable
neighbourhood. The common closure condition gives
[countable extent](common-closure-countable-extent.md).
A normal countably metacompact space is
[countably paracompact](normal-countably-metacompact-implies-countably-paracompact.md).
The singletons cover $X$ by at most $\aleph_1$ Lindelöf subspaces, so the
[Lindelöf cover criterion](countable-tightness-lindelof-cover-shrinking.md)
applies. $\blacksquare$
