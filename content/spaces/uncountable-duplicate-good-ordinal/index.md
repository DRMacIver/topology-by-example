---
name: Duplicate with uncountable fibres of the compactification of Good’s ordinal Dowker space
requires: [club-guessing-star]
construction:
  operator: uncountable-duplicate
  args: [compact-good-ordinal-dowker]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.UncountableDuplicate.Space (OnePoint (TopologyByExample.GoodDowker.OrdinalDowker required_pos_club_2d_guessing_2d_star))
  module: TopologyByExample.Operators.UncountableDuplicate
forms:
  subject: the duplicate with uncountable fibres of the compactification of Good’s ordinal Dowker space
---
## Definition

Assume [club guessing with cofinal intersections](../../axioms/club-guessing-star.md).
Take the [duplicate with uncountable fibres](../../operators/uncountable-duplicate.md)
of [the compactification of Good’s ordinal Dowker space](../compact-good-ordinal-dowker/index.md).
For every point $x$ adjoin isolated points $d(x,r)$ indexed by $r\in\mathbb R$.
At $x$ take an open neighbourhood in the original space, include all
the leaves over it and then delete finitely many leaves. These sets
form a neighbourhood base.
