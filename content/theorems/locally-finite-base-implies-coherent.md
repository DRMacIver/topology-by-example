---
name: "Coherence from a locally finite base"
kind: implication
hypotheses: [locally-finite-base]
conclusion: coherent
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.coherent
---
## Statement

Every space with a [locally finite base](../properties/locally-finite-base.md)
is [coherent](../properties/coherent.md).

## Proof

The intersection of two compact saturated sets is a subset of
the closure of the first, hence [compact](locally-finite-base-compact-closures.md). $\blacksquare$
