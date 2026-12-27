---
name: Compatible indices and countable covers by $F_\sigma$ sets
kind: general
concerns:
  properties: [perfectly-normal]
status: lean
lean: TopologyByExample.HasCompatibleIndices.of_fsigma_cover
---
## Statement

Suppose a [perfectly normal](../properties/perfectly-normal.md)
space $X$ is covered by countably many $F_\sigma$ sets, each
[admitting compatible indices](weak-dimension-compatible-indices.md).
Then $X$ admits compatible indices.

## Proof

Write each member of the cover as a countable union of closed subsets
of $X$. Each of these closed subsets admits compatible indices by
[pullback](proper-compatible-indices.md) along its closed inclusion
in the original member. Together they form a countable closed cover
of $X$. Perfect normality makes every closed set a $G_\delta$, so the
[closed cover theorem](compatible-indices-closed-cover.md) applies.
$\blacksquare$

## Consequences

Conversely, every $F_\sigma$ subspace of a perfectly normal space
admitting compatible indices inherits the property. Its closed
pieces inherit it from the ambient space, and the subspace is itself
perfectly normal, so the closed cover theorem applies again.

In a perfectly normal $T_1$ space the property is therefore preserved
and reflected by deleting one point. The puncture is open, hence
$F_\sigma$, and the singleton is closed and
[compact](compatible-indices-compact.md).
