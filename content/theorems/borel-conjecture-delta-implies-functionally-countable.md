---
name: Borel’s conjecture makes Gerlits–Nagy δ spaces functionally countable
kind: implication
hypotheses: [delta-space]
conclusion: functionally-countable
axioms: [borel-conjecture]
status: lean
lean: TopologyByExample.FunctionallyCountable.of_delta
---
## Statement

If [Borel’s conjecture](../axioms/borel-conjecture.md) holds,
every [Gerlits–Nagy δ](../properties/delta-space.md) space is [functionally countable](../properties/functionally-countable.md).

## Proof

Under this assumption all [metrizable continuous images](borel-conjecture-delta-images.md)
of such a space are countable. Take the target to be the real line. $\blacksquare$
