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

Every open cover in the metric topology has a locally finite open
refinement. Since metric spaces are completely regular, only
[finitely many members of the refinement are nonempty](pseudocompact-locally-finite-open.md).
Thus the metric space is Lindelöf and hence
[separable](lindelof-metrizable-implies-separable.md). $\blacksquare$
