---
name: σ-compact weakly locally compact spaces are σ-locally compact
kind: implication
hypotheses: [sigma-compact, weakly-locally-compact]
conclusion: sigma-locally-compact
status: lean
lean: TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace
cross_ids:
  pi-base: [T000053, T000122]
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[weakly locally compact](../properties/weakly-locally-compact.md) space is
[σ-locally compact](../properties/sigma-locally-compact.md).

## Proof

By definition, a space is σ-locally compact exactly when it is σ-compact and
weakly locally compact. $\blacksquare$
