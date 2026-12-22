---
name: σ-compact KC Baire spaces with open orbits are weakly locally compact
kind: implication
hypotheses: [open-orbits, baire, sigma-compact, kc-space]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.OrbitInteriors.weaklyLocallyCompact_of_kc
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) [KC](../properties/kc-space.md)
[Baire space](../properties/baire.md) with
[open homeomorphism orbits](../properties/open-orbits.md) is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Each point has a [closed compact neighbourhood](open-orbits-baire-sigma-compact-kc-implies-locally-relatively-compact.md),
so in particular it has a compact neighbourhood. $\blacksquare$
