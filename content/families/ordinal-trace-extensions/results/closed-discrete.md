---
name: 'A closed discrete set of size $\aleph_1$'
order: 11
when: [misses]
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.closed_discrete
---
## Statement

When the patches miss some uncountable set, $Y$ has a closed discrete
subset of size $\aleph_1$.

## Proof

By the [extent test](extent.md) some uncountable subset of $Y$
has no accumulation point and is therefore
[closed and discrete](../../../properties/countable-extent.md).
Its size is exactly [the cardinality of $Y$](../values/cardinality-aleph-one.md). $\blacksquare$
