---
name: 'Countable metrizable spaces with a compact-open topological homeomorphism group'
kind: implication
hypotheses: [countable, metrizable, compact-open-homeo-group, ~discrete]
conclusion: compact
status: lean
lean: TopologyByExample.CountableMetrizable.compactSpace_of_compactOpen
---
## Statement

A [countable](../properties/countable.md) [metrizable](../properties/metrizable.md) space with a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md) is [compact](../properties/compact.md) or [discrete](../properties/discrete.md).

## Proof

Let $X$ be such a space. If its isolated points are dense, the
[theorem on metrizable spaces with a dense set of isolated points](dense-isolated-metrizable-compact-open-homeo-group.md) applies. Otherwise some nonempty open set
contains no isolated point of $X$. The space $X$ is completely regular and countable, and hence [zero-dimensional](countable-completely-regular-implies-zero-dimensional.md), so this open set contains a nonempty clopen set $W$. The subspace $W$ is countable and
metrizable and has no isolated points, so it [is homeomorphic to $\mathbb Q$](sierpinski-rationals-characterisation.md). A clopen summand of a space with a compact-open topological
homeomorphism group [has one as well](sum-compact-open-homeo-group-reflects.md), but
[$\mathbb Q$ does not](../spaces/rationals/compact-open-homeo-group.md), which is a contradiction. $\blacksquare$
