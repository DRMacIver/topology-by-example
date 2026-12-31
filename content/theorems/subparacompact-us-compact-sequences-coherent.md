---
name: Coherence from sequential compactness of compact sets in subparacompact spaces
kind: general
concerns: {properties: [subparacompact, unique-sequential-limits, compact, sequentially-compact, coherent]}
status: lean
lean: TopologyByExample.CompactGDelta.coherent_of_subparacompact
---
## Statement

Suppose $X$ is [subparacompact](../properties/subparacompact.md)
and has [unique sequential limits](../properties/unique-sequential-limits.md).
If every [compact](../properties/compact.md) subset is
[sequentially compact](../properties/sequentially-compact.md), then
$X$ is [coherent](../properties/coherent.md).

## Proof

Any two compact subsets are sequentially compact. Uniqueness of limits
ensures that [their intersection is sequentially compact](sequentially-compact-intersection-unique-limits.md),
hence countably compact. Uniqueness for constant sequences makes $X$
[$T_1$](unique-sequential-limits-implies-t1.md).
Thus [the intersection is compact](subparacompact-compact-intersection.md),
as required in particular for compact saturated sets. $\blacksquare$
