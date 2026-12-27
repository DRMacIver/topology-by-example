---
name: The one-point compactification of Nyikos’s diamond Dowker space is not first countable
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.not_firstCountable_onePoint
concerns:
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
  properties: [first-countable]
---
## Statement

Assume [diamond](../axioms/diamond.md). The
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md)
is not [first countable](../properties/first-countable.md).

## Proof

The added point has [character $\aleph_1$](nyikos-one-point-character.md).
It therefore has no countable neighbourhood base. $\blacksquare$
