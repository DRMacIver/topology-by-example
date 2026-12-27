---
name: "Countable compact sets and real images"
kind: implication
hypotheses: [compact-bounded, compact-sets-countable]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.CompactBoundedSpace.of_compactSetsCountable
---
## Statement

A [compact-bounded](../properties/compact-bounded.md) space in which
[every compact set is countable](../properties/compact-sets-countable.md)
is [functionally countable](../properties/functionally-countable.md).

## Proof

Each continuous real-valued function has the same range as
[its restriction to some compact set](compact-bounded-full-image.md).
This set is countable by hypothesis. $\blacksquare$
