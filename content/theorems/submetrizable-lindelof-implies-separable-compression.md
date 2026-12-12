---
name: Lindelöf submetrizable spaces have a separable metrizable compression
kind: implication
hypotheses: [submetrizable, lindelof]
conclusion: separable-compression
status: lean
lean: TopologyByExample.SeparableCompression.of_lindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [submetrizable](../properties/submetrizable.md)
space has a [separable metrizable compression](../properties/separable-compression.md).

## Proof

Take a coarser metrizable topology. Every open cover in this topology is an open
cover in the original topology and hence has a countable subcover. The coarser
topology is therefore Lindelöf, so it is
[separable](lindelof-metrizable-implies-separable.md). $\blacksquare$
