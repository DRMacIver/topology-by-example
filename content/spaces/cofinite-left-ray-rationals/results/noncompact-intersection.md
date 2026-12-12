---
name: A noncompact intersection of compact saturated sets
status: lean
lean: TopologyByExample.CofiniteLeftRayRat.noncompact_intersection
order: 3
---
## Statement

For any $x<y$, the sets $(-\infty,x]$ and $(-\infty,x)\cup\{y\}$ are compact
and saturated, but their intersection $(-\infty,x)$ is noncompact.

## Proof

Each set is [compact](compact-subsets.md) since it has a greatest element.
Both are saturated since the space is [T₁](../t1.md).
Their intersection is a [nonempty open set](open-subsets.md), hence
noncompact. $\blacksquare$
