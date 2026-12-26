---
name: Real images of weakly Lindelöf P-spaces
kind: implication
hypotheses: [p-space, weakly-lindelof]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.FunctionallyCountable.of_pSpace_weaklyLindelof
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[P-space](../properties/p-space.md) is [functionally countable](../properties/functionally-countable.md).

## Proof

The fibres of a continuous real function are
[open](p-space-maps-to-gdelta-points.md). Select countably many fibres
with dense union. Every nonempty fibre must meet one of these and
therefore is one of them. $\blacksquare$
