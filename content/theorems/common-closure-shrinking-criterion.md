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
If $X$ admits an injection into a second-countable space satisfying
the [common closure condition](common-closure-countable-intersections.md),
then $X$ is [shrinking](../properties/shrinking.md) exactly when
$|X|\leq\aleph_1$.

## Proof

The [increasing cover argument](common-closure-shrinking-cardinality.md)
gives necessity. Conversely, local countability gives countable
tightness by intersecting a closure witness with a countable
neighbourhood. The common closure condition gives
[countable extent](common-closure-countable-extent.md).
The [shrinking argument at size $\aleph_1$](aleph-one-countable-tightness-extent-shrinking.md)
applies since the singletons give a cover by at most $\aleph_1$
compact sets, allowing empty pieces if necessary. $\blacksquare$
