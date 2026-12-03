---
name: No sigma-locally finite base
status: lean
lean: TopologyByExample.SuslinLine.not_sigmaLocallyFiniteBase
axioms:
- binary-souslin-tree
---
## Statement

The space $S$ has no [σ-locally finite base](../../../properties/sigma-locally-finite-base.md).

## Proof

Since $S$ satisfies the [countable chain condition](countable-chain-condition.md), a σ-locally finite base would make $S$ second countable by the theorem that [a σ-locally finite base in a space with the countable chain condition is countable](../../../theorems/countable-chain-condition-sigma-locally-finite-base-implies-second-countable.md). Every second countable space is separable, contradicting that $S$ is [not separable](../separable.md). $\blacksquare$
