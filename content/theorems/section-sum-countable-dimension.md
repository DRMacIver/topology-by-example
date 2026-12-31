---
name: A marked sum of compact zero-dimensional rows is countable-dimensional
kind: general
concerns: {properties: [countable-dimensional, compact, zero-dimensional]}
status: lean
lean: TopologyByExample.SectionSum.countable_dimension
---
## Statement

The [marked sum](section-sum-density.md) of copies of a [compact](../properties/compact.md) [zero-dimensional](../properties/zero-dimensional.md) space over a free ultrafilter on $\mathbb N$ is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

The inclusion of a row is continuous, so its image is compact. On this compact set the map back to the ordinary disjoint sum is [continuous](section-sum-compact.md). The row is therefore homeomorphic to the original space. These zero-dimensional subspaces cover the marked sum. $\blacksquare$
