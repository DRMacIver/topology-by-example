---
name: 'A countable $\pi$-base is σ-locally finite'
kind: implication
hypotheses: [countable-pi-weight]
conclusion: sigma-locally-finite-pi-base
status: lean
lean: TopologyByExample.SigmaLocallyFinitePiBase.of_countable
---
## Statement

A space of [countable $\pi$-weight](../properties/countable-pi-weight.md)
has a [σ-locally finite $\pi$-base](../properties/sigma-locally-finite-pi-base.md).

## Proof

Give each member of a countable $\pi$-base its own family. Each
family then has at most one member, so is locally finite. $\blacksquare$
