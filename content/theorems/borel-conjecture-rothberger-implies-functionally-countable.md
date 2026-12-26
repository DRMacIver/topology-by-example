---
name: Borel’s conjecture makes Rothberger spaces functionally countable
kind: implication
hypotheses: [rothberger]
conclusion: functionally-countable
axioms: [borel-conjecture]
status: lean
lean: TopologyByExample.FunctionallyCountable.of_rothberger
---
## Statement

If [Borel’s conjecture](../axioms/borel-conjecture.md) holds,
every [Rothberger](../properties/rothberger.md) space is [functionally countable](../properties/functionally-countable.md).

## Proof

Under this assumption all [metrizable continuous images](borel-conjecture-rothberger-images.md)
of such a space are countable. Take the target to be the real line. $\blacksquare$
