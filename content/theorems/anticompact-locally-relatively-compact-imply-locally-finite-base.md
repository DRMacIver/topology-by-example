---
name: "A locally finite base from finite closed neighbourhoods"
kind: implication
hypotheses: [anticompact, locally-relatively-compact]
conclusion: locally-finite-base
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.of_anticompact
---
## Statement

Every [anticompact](../properties/anticompact.md),
[locally relatively compact](../properties/locally-relatively-compact.md)
space has a [locally finite base](../properties/locally-finite-base.md).

## Proof

Each point has an open neighbourhood with compact and hence finite
closure. Thus the space is [Alexandrov](locally-finite-implies-alexandrov.md)
and each singleton has finite closure. This gives a
[point-finite base](alexandrov-finite-closures-point-finite-base.md),
which is [locally finite](point-finite-base-locally-finite-imply-locally-finite-base.md)
since each point has a finite neighbourhood. $\blacksquare$
