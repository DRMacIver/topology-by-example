---
name: 'Compact sets in locally second countable spaces'
kind: general
concerns:
  properties: [locally-second-countable, countable-type]
status: lean
lean: TopologyByExample.CountableTypeSpace.countable_character_of_locallySecondCountable
---
## Statement

In a [locally second countable](../properties/locally-second-countable.md)
space every compact set has [countable character](../properties/countable-type.md).

## Proof

Let $K$ be compact. Take interiors of second countable neighbourhoods
and cover $K$ by finitely many of these open subspaces. Each has a
countable base. The union of the chosen bases is a countable family
of open sets in the whole space. For any open set containing $K$,
the members of this family lying inside it cover $K$, and finitely
many suffice. Thus the finite unions containing $K$ give a countable
outer base. $\blacksquare$
