---
name: Metrizable Rothberger spaces are countable under Borel’s conjecture
kind: implication
hypotheses: [metrizable, rothberger]
conclusion: countable
axioms: [borel-conjecture]
status: lean
lean: TopologyByExample.SelectionPrinciples.countable_of_rothberger_borel
---
## Statement

Under [Borel’s conjecture](../axioms/borel-conjecture.md), every
[metrizable](../properties/metrizable.md) [Rothberger](../properties/rothberger.md)
space is [countable](../properties/countable.md).

## Proof

Apply [countability of metrizable images](borel-conjecture-rothberger-images.md)
to the identity map. $\blacksquare$
