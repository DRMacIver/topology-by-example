---
name: Regular spaces with a σ-locally finite base are pseudometrizable
kind: implication
hypotheses: [regular, sigma-locally-finite-base]
conclusion: pseudometrizable
status: lean
lean: TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
---
## Statement

Regular spaces with a σ-locally finite base are pseudometrizable.

## Proof

The construction in the [Nagata–Smirnov theorem](regular-t0-sigma-locally-finite-base-implies-metrizable.md)
uses regularity and the σ-locally finite base to obtain a map to a
countable product of metric spaces inducing the given topology.
Only injectivity needs the T₀ hypothesis. Pulling back a compatible
metric from the product gives a pseudometric inducing the topology. $\blacksquare$
