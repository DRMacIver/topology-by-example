---
name: Čech-complete Menger spaces are σ-compact
kind: implication
hypotheses: [cech-complete, menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CechCompleteSpace.sigmaCompact_of_menger
---
## Statement

Every [Čech-complete](../properties/cech-complete.md)
[Menger](../properties/menger.md) space is [σ-compact](../properties/sigma-compact.md).

## Proof

A Čech-complete space is regular and has a complete sequence of neighbourhood
covers by the [cover criterion](cech-complete-cover-criterion.md).
Apply the [Menger theorem for complete sequences of covers](regular-complete-covers-menger-implies-sigma-compact.md).
In particular, this applies to Čech-complete [Hurewicz](../properties/hurewicz.md)
spaces since [Hurewicz implies Menger](hurewicz-implies-menger.md). $\blacksquare$
