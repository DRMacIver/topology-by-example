---
name: The one-point compactification of Nyikos’s diamond Dowker space is Fréchet–Urysohn
kind: general
status: lean
axioms: [diamond]
lean: TopologyByExample.NyikosDowker.frechetUrysohn_onePoint
concerns:
  properties: [frechet-urysohn]
  spaces: [nyikos-diamond-dowker]
  operators: [one-point-compactification]
references:
  - source: nyikos-1999-dowker
    locator: Section 1, pp. 264–271
    note: the one-point compactification of the diamond construction
---
## Statement

Assume [diamond](../axioms/diamond.md). The
[one-point compactification](../operators/one-point-compactification.md)
of [Nyikos’s diamond Dowker space](../spaces/nyikos-diamond-dowker/index.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Diamond supplies the [delayed enumeration](diamond-delayed-strip-enumeration.md)
and [guessing ladder system](diamond-guessing-ladders.md) for the
construction. The resulting space is
[Hausdorff](../spaces/nyikos-diamond-dowker/t2.md),
[weakly locally compact](../spaces/nyikos-diamond-dowker/weakly-locally-compact.md)
and [completely normal](../spaces/nyikos-diamond-dowker/completely-normal.md).
Its countably compact subsets are
[compact](nyikos-countably-compact-subsets-compact.md), so the
[Fréchet–Urysohn criterion](one-point-compactification-frechet-urysohn-criterion.md)
applies. $\blacksquare$
