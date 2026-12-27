---
name: Borel’s conjecture makes projectively Rothberger spaces functionally countable
kind: implication
hypotheses: [projectively-rothberger]
conclusion: functionally-countable
axioms: [borel-conjecture]
status: lean
lean: TopologyByExample.FunctionallyCountable.of_projectiveRothberger_borel
---
## Statement

Under [Borel’s conjecture](../axioms/borel-conjecture.md),
every [projectively Rothberger](../properties/projectively-rothberger.md) space is [functionally countable](../properties/functionally-countable.md).

## Proof

The range of each continuous real function is a separable metrizable
image and therefore Rothberger. Under Borel’s conjecture it is
[countable](borel-conjecture-metrizable-rothberger-countable.md). $\blacksquare$
