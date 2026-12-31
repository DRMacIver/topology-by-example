---
name: σ-compact locally pseudometrizable spaces are second countable
kind: implication
hypotheses: [locally-pseudometrizable, sigma-compact]
conclusion: second-countable
status: lean
lean: TopologyByExample.LocallyPseudoMetrizableSpace.secondCountable_of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[locally pseudometrizable](../properties/locally-pseudometrizable.md)
space is [second countable](../properties/second-countable.md).

## Proof

Each point has a pseudometrizable neighbourhood, which admits a
[σ-locally finite base](pseudometrizable-implies-sigma-locally-finite-base.md).
In a σ-compact space the existence of such neighbourhoods gives a
[countable base for the whole space](sigma-compact-local-bases-second-countable.md).
$\blacksquare$
