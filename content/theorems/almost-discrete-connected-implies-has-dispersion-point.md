---
name: 'Connected almost discrete spaces have a dispersion point'
kind: implication
hypotheses: [almost-discrete, connected]
conclusion: has-dispersion-point
status: lean
lean: TopologyByExample.AlmostDiscreteSpace.dispersion
cross_ids:
  pi-base: [T000578]
---
## Statement

Every connected almost discrete space has a dispersion point.

## Proof

Deleting the unique nonisolated point leaves a discrete subspace,
which is totally disconnected. $\blacksquare$
