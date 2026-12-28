---
name: One-point compactification of Good’s ordinal Dowker space
requires: [club-guessing-star]
construction:
  operator: one-point-compactification
  args: [good-ordinal-dowker-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: OnePoint (TopologyByExample.GoodDowker.OrdinalDowker required_pos_club_2d_guessing_2d_star)
  module: TopologyByExample.Spaces.GoodOrdinalLevels
forms:
  subject: the one-point compactification of Good’s ordinal Dowker space
---
## Definition

Assume [club guessing with cofinal intersections](../../axioms/club-guessing-star.md).
Take the [one-point compactification](../../operators/one-point-compactification.md)
of [Good’s ordinal Dowker space](../good-ordinal-dowker-space/index.md).
Neighbourhoods of the additional point have a base of complements of compact
closed subsets of the ordinal space.
