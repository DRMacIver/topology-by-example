---
name: A shrinking principle for first-countable spaces with the countable chain condition
kind: general
concerns: {properties: [first-countable, countable-chain-condition, collectionwise-hausdorff, normal-hausdorff, countably-metacompact, shrinking]}
status: lean
lean: TopologyByExample.RudinDiagonal.ch_iff_ccc
---
## Statement

The [continuum hypothesis](../axioms/ch.md) is equivalent to the
following statement. Every [first-countable](../properties/first-countable.md),
[normal Hausdorff](../properties/normal-hausdorff.md),
[countably metacompact](../properties/countably-metacompact.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space satisfying the
[countable chain condition](../properties/countable-chain-condition.md)
is [shrinking](../properties/shrinking.md).

## Proof

The countable chain condition does two jobs. Together with the
collectionwise Hausdorff property it gives
[countable extent](collectionwise-hausdorff-countable-chain-condition-implies-countable-extent.md).
Together with first countability and Hausdorffness it gives
[cardinality at most the continuum](first-countable-ccc-hausdorff-cardinality.md).
First countability also gives countable tightness, so under CH the
[shrinking theorem](ch-countable-tightness-extent-shrinking.md) applies.

Conversely,
[Rudin's surface with translations](../spaces/translation-rudin-manifold/index.md)
satisfies all the hypotheses. Indeed it has plane charts and is
normal Hausdorff, countably paracompact and separable, hence
[satisfies the countable chain condition](separable-implies-countable-chain-condition.md).
It has countable extent, so it is even
[collectionwise normal](countable-extent-normal-hausdorff-implies-collectionwise-normal.md).
In particular it is collectionwise Hausdorff. Its [shrinking property implies CH](../spaces/translation-rudin-manifold/shrinking.md). $\blacksquare$
