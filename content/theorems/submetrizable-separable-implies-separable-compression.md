---
name: Separable submetrizable spaces have a separable metrizable compression
kind: implication
hypotheses: [submetrizable, separable]
conclusion: separable-compression
status: lean
lean: TopologyByExample.SeparableCompression.of_separable
---
## Statement

Every [separable](../properties/separable.md) [submetrizable](../properties/submetrizable.md)
space has a [separable metrizable compression](../properties/separable-compression.md).

## Proof

Choose a coarser metrizable topology. Every nonempty open set in this topology
is open in the original topology, so a countable dense subset remains dense.
$\blacksquare$
