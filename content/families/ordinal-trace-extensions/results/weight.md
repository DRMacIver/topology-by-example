---
name: 'A base indexed by countable ordinals'
order: 1
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.weight
---
## Statement

The extension has a base of cardinality at most $\aleph_1$.

## Proof

Take the [compact open base](../values/compact-open-basis.md).
Each member of the [ordinal base](../../ordinal-patches/results/base.md)
gives only countably many lifts. The remaining basic open sets
are the countably many integer singletons. $\blacksquare$
