---
name: 'A σ-locally finite base gives countable type'
kind: implication
hypotheses: [sigma-locally-finite-base]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_sigmaLocallyFiniteBase
---
## Statement

Every space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md)
is [of countable type](../properties/countable-type.md).

## Proof

Each compact set already
[has countable character](sigma-locally-finite-base-compact-character.md)
and so is its own compact enlargement. $\blacksquare$
