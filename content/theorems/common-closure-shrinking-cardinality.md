---
name: An upper bound for shrinking under the common closure condition
kind: general
concerns: {properties: [shrinking, locally-countable, cardinality-aleph-one]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.bound
---
## Statement

A [locally countable](../properties/locally-countable.md)
[shrinking](../properties/shrinking.md) space $X$ has cardinality at most
$\aleph_1$ whenever some injection of $X$ into a
[second-countable](../properties/second-countable.md) space satisfies the
[common closure condition](common-closure-countable-intersections.md).

## Proof

Shrink the [increasing cover](common-closure-thin-cover.md). Each of
the new open sets has countable closure since the closure is contained
in its assigned cover member. There are at most $\aleph_1$ members
and their union is the whole space. $\blacksquare$
