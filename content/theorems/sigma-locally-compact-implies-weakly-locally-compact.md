---
name: σ-locally compact spaces are weakly locally compact
kind: implication
hypotheses: [sigma-locally-compact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact
cross_ids:
  pi-base: [T000008]
---
## Statement

Every [σ-locally compact](../properties/sigma-locally-compact.md) space is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

A σ-locally compact space is, by definition,
[σ-compact](../properties/sigma-compact.md) and weakly locally compact; in
particular it is weakly locally compact. $\blacksquare$
