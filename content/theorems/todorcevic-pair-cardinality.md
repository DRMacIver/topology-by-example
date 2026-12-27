---
name: 'Each factor of Todorčević’s pair has cardinality $\aleph_1$'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Side.cardinality
concerns:
  spaces: [todorcevic-left, todorcevic-right]
  properties: [countable]
---
## Statement

The [left](../spaces/todorcevic-left/index.md) and [right](../spaces/todorcevic-right/index.md) factors of Todorčević’s pair each have cardinality $\aleph_1$.

## Proof

The underlying set of either space consists of all [countable ordinals](../glossary/ordinal-and-cofinality.md), so its cardinality is $|\omega_1|=\aleph_1$. $\blacksquare$
