---
name: Locally pseudometrizable T₀ spaces are locally metrizable
kind: implication
hypotheses: [locally-pseudometrizable, t0]
conclusion: locally-metrizable
status: lean
lean: TopologyByExample.LocallyPseudoMetrizableSpace.locallyMetrizable
---
## Statement

Locally pseudometrizable T₀ spaces are locally metrizable.

## Proof

Each pseudometrizable neighbourhood inherits the T₀ axiom and hence
is [metrizable](pseudometrizable-t0-implies-metrizable.md). $\blacksquare$
