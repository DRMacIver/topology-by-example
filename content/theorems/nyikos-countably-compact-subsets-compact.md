---
name: Countably compact subsets of Nyikos’s space are compact
kind: general
status: lean
lean: TopologyByExample.NyikosDowker.physical_compact_of_countablyCompact
concerns:
  properties: [countably-compact, compact]
  spaces: [nyikos-diamond-dowker]
---
## Statement

For any [delayed enumeration](diamond-delayed-strip-enumeration.md)
and [guessing ladder system](diamond-guessing-ladders.md) in
[Nyikos’s construction](../spaces/nyikos-diamond-dowker/index.md), every
[countably compact](../properties/countably-compact.md) subset of the
resulting space is [compact](../properties/compact.md).

## Proof

Such a subset is [countable](nyikos-countably-compact-subsets-countable.md).
Every open cover therefore has a countable subcover, obtained by choosing
one member at each point. Countable compactness gives a finite subcover.
$\blacksquare$
