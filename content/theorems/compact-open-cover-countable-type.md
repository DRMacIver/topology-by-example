---
name: Compact open covers and countable type
kind: general
concerns:
  properties: [countable-type, compact-open-basis]
status: lean
lean: TopologyByExample.CountableTypeSpace.of_compact_open_cover
---
## Statement

Every space covered by compact open sets is [of countable type](../properties/countable-type.md).

## Proof

Each compact subset is covered by finitely many members of the cover.
Their union is compact and open and is its own least open neighbourhood. $\blacksquare$
