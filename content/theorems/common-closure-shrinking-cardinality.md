---
name: An upper bound for shrinking under the common closure condition
kind: general
concerns: {properties: [shrinking, locally-countable, cardinality-aleph-one]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.bound
---
## Statement

A [locally countable](../properties/locally-countable.md)
[shrinking](../properties/shrinking.md) space admitting an injection
into a second-countable space with the
[common closure property](common-closure-countable-intersections.md)
has cardinality at most $\aleph_1$.

## Proof

Shrink the [increasing cover](common-closure-thin-cover.md). Each of
the new open sets has countable closure since the closure is contained
in its assigned cover member. There are at most $\aleph_1$ members
and their union is the whole space. $\blacksquare$
