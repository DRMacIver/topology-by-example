---
name: Compact sober coherent spaces with a compact open basis are spectral
kind: implication
hypotheses:
- compact
- sober
- coherent
- compact-open-basis
conclusion: spectral
status: lean
lean: TopologyByExample.Spectral.of_coherent
---
## Statement

Compact sober coherent spaces with a compact open basis are spectral.

## Proof

Open sets are saturated, so coherence gives compactness of the intersection of any two compact open sets. The remaining conditions hold by hypothesis. $\blacksquare$
