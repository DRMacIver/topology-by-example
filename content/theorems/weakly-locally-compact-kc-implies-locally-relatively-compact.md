---
name: Every weakly locally compact KC space is locally relatively compact
kind: implication
hypotheses: [weakly-locally-compact, kc-space]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.locallyRelativelyCompactSpace_of_weaklyLocallyCompact_kc
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md) [KC space](../properties/kc-space.md) is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point $x$ has a compact neighbourhood $K$. Because the space is KC, $K$ is also closed, so every point admits a closed compact neighbourhood. $\blacksquare$
