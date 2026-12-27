---
name: 'Local finiteness gives point finiteness'
kind: implication
hypotheses: [locally-finite-base]
conclusion: point-finite-base
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.pointFinite
---
## Statement

A [locally finite base](../properties/locally-finite-base.md)
is [point-finite](../properties/point-finite-base.md).

## Proof

At $x$ choose a neighbourhood which meets only finitely many
members of the base. Every member containing $x$ meets it. $\blacksquare$
