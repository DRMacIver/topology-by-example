---
name: σ-locally compact spaces are σ-compact
kind: implication
hypotheses: [sigma-locally-compact]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.sigmaCompactSpace_of_sigmaLocallyCompact
cross_ids:
  pi-base: [T000005, T000237]
---
## Statement

Every [σ-locally compact](../properties/sigma-locally-compact.md) space is
[σ-compact](../properties/sigma-compact.md).

## Proof

A σ-locally compact space is, by definition, σ-compact and
[weakly locally compact](../properties/weakly-locally-compact.md); in particular
it is σ-compact. $\blacksquare$
