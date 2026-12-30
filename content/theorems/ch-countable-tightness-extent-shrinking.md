---
name: Under CH shrinking in spaces of size at most the continuum
kind: implication
hypotheses: [countable-tightness, countably-metacompact, normal-hausdorff, countable-extent, cardinality-at-most-c]
conclusion: shrinking
axioms: [ch]
status: lean
lean: TopologyByExample.ChartShrinking.continuum
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Every [normal Hausdorff](../properties/normal-hausdorff.md),
[countably metacompact](../properties/countably-metacompact.md) space
of [cardinality at most the continuum](../properties/cardinality-at-most-c.md)
with [countable tightness](../properties/countable-tightness.md) and
[countable extent](../properties/countable-extent.md) is
[shrinking](../properties/shrinking.md).

## Proof

There are at most $\aleph_1$ singletons, so the
[argument for cardinality $\aleph_1$](aleph-one-countable-tightness-extent-shrinking.md)
applies verbatim, allowing empty pieces. $\blacksquare$

## Application

The [component bound](open-components-countable-extent-first-countable-cardinality.md)
supplies the size assumption for first-countable Hausdorff spaces with
compact neighbourhoods, open components and countable extent. This
includes normal Hausdorff manifolds of countable extent, with or without
boundary. First countability also gives countable tightness. Thus under
CH a normal space in that setting is shrinking if and only if it is
countably metacompact. The condition is necessary since
[shrinking implies countable paracompactness](shrinking-implies-countably-paracompact.md),
which [implies countable metacompactness](countably-paracompact-implies-countably-metacompact.md).
