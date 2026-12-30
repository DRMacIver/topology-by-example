---
name: Hereditary shrinking from countable closure differences under CH
kind: general
concerns: {properties: [shrinking, countable-tightness, cardinality-at-most-c, zero-dimensional]}
axioms: [ch]
status: lean
lean: TopologyByExample.UltrafilterRows.AlmostClosure.shrinking
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md).
Let $X$ be a Hausdorff space of [countable tightness](../properties/countable-tightness.md)
and [size at most the continuum](../properties/cardinality-at-most-c.md).
Suppose $e:X\to Y$ is a continuous injection between
[zero-dimensional](../properties/zero-dimensional.md) spaces with
$Y$ second countable. If the [closure differences](countable-closure-difference.md)
are countable, every subspace of $X$ is [shrinking](../properties/shrinking.md).

## Proof

Every subspace inherits the size bound and countable tightness.
Its restricted map satisfies the
[common closure condition](countable-closure-difference-common.md),
giving [countable extent](common-closure-countable-extent.md).
[Ultranormality and countable paracompactness](countable-closure-difference-subspaces.md)
supply the remaining hypotheses of the
[shrinking theorem under CH](ch-countable-tightness-extent-shrinking.md). $\blacksquare$
