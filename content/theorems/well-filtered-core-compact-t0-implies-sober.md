---
name: Well-filtered core-compact T₀ spaces are sober
kind: implication
hypotheses: [t0, well-filtered, core-compact]
conclusion: sober
status: lean
lean: TopologyByExample.soberSpace_of_wellFiltered_of_coreCompact
---
## Statement

Every [T₀](../properties/t0.md) [well-filtered](../properties/well-filtered.md) [core-compact](../properties/core-compact.md) space is [sober](../properties/sober.md).

## Proof

Every [well-filtered core-compact space is locally compact](well-filtered-core-compact-implies-locally-compact.md), and every [locally compact well-filtered T₀ space is sober](well-filtered-locally-compact-t0-implies-sober.md). $\blacksquare$
