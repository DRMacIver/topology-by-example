---
name: 'A criterion for first countability using singleton saturations'
kind: general
concerns:
  properties: [well-filtered, locally-compact, first-countable, gdelta-points]
status: lean
lean: TopologyByExample.FilteredCharacter.first_iff
---
## Statement

A [locally compact](../properties/locally-compact.md)
[well-filtered](../properties/well-filtered.md) space is
[first countable](../properties/first-countable.md) if and only if
the intersection of the open neighbourhoods of each point is a
$G_\delta$ set.

## Proof

Each singleton is compact, and a countable outer base of the singleton
is just a countable base at the point. Apply the
[compact set criterion](well-filtered-compact-character.md). $\blacksquare$
