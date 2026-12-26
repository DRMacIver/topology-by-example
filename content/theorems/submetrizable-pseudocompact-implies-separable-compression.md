---
name: Pseudocompact submetrizable spaces have a separable metrizable compression
kind: implication
hypotheses: [submetrizable, pseudocompact]
conclusion: separable-compression
status: lean
lean: TopologyByExample.SeparableCompression.of_pseudocompact
---
## Statement

Every [pseudocompact](../properties/pseudocompact.md)
[submetrizable](../properties/submetrizable.md) space has a
[separable metrizable compression](../properties/separable-compression.md).

## Proof

Take a coarser metric topology. Every continuous real-valued function
for this topology is continuous for the original topology and hence
bounded. The metric space is therefore pseudocompact.

Metric spaces are paracompact and Hausdorff, so this one is
[compact](paracompact-locally-hausdorff-pseudocompact-implies-compact.md).
It is therefore Lindelöf and hence
[separable](lindelof-metrizable-implies-separable.md). $\blacksquare$
