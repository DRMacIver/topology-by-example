---
name: "σ-discrete spaces contain no Cantor set"
kind: implication
hypotheses: [sigma-discrete]
conclusion: ~contains-cantor-set
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.not_containsCantorSet
---
## Statement

No [σ-discrete](../properties/sigma-discrete.md) space contains
a [Cantor set](../properties/contains-cantor-set.md).

## Proof

A Cantor copy would inherit [σ-discreteness](continuous-injection-sigma-discrete.md).
It is second countable, so has countable spread. Thus it would be
[countable](sigma-discrete-countable-spread-imply-countable.md),
contradicting its [cardinality](contains-cantor-set-cardinality.md). $\blacksquare$
