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
Let $X$ be a Hausdorff space of
[size at most the continuum](../properties/cardinality-at-most-c.md).
Suppose $e:X\to Y$ is a continuous injection between
[zero-dimensional](../properties/zero-dimensional.md) spaces with
$Y$ second countable. If the [closure differences](countable-closure-difference.md)
are countable, every subspace of $X$ is [shrinking](../properties/shrinking.md).

## Proof

The space $X$ is [hereditarily separable](countable-closure-difference.md),
hence of [countable tightness](hereditarily-separable-implies-countable-tightness.md).
Every subspace inherits this and the size bound.
Its restricted map satisfies the
[common closure condition](countable-closure-difference-common.md),
giving [countable extent](common-closure-countable-extent.md).
[Ultranormality and countable paracompactness](countable-closure-difference-subspaces.md)
supply the remaining hypotheses of the
[shrinking theorem under CH](ch-countable-tightness-extent-shrinking.md). $\blacksquare$
