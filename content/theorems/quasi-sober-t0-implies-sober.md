---
name: Quasi-sober T₀ spaces are sober
kind: implication
hypotheses: [quasi-sober, t0]
conclusion: sober
cross_ids:
  pi-base: [T000512]
status: lean
lean: TopologyByExample.sober_of_quasiSober
---
## Statement

Every [quasi-sober](../properties/quasi-sober.md) [T₀](../properties/t0.md)
space is [sober](../properties/sober.md).

## Proof

Quasi-sobriety gives a generic point for each nonempty irreducible closed
set. Two generic points of the same set have identical closures, so the
T₀ condition makes them equal. $\blacksquare$
