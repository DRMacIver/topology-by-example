---
name: Every almost discrete Toronto space is finite
kind: implication
hypotheses:
- toronto
- almost-discrete
conclusion: finite
status: lean
lean: TopologyByExample.TorontoSpace.finite_of_almostDiscrete
cross_ids:
  pi-base:
  - T000844
---
## Statement

Every almost discrete Toronto space is finite.

## Proof

If the space were infinite, deleting the only nonisolated point would leave a discrete subspace of the same cardinality. The two spaces cannot be homeomorphic. $\blacksquare$
