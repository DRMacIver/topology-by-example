---
name: Coherence of a countable power implies coherence of the factor
kind: transfer
operator: countable-power
clauses:
  - [~result.coherent, arg1.coherent]
status: lean
lean: TopologyByExample.coherentSpace_of_countablePower
---
## Statement

If the [countable power](../operators/countable-power.md) of $X$ is
[coherent](../properties/coherent.md), then $X$ is coherent.

## Proof

Projection onto the first coordinate is a left inverse to the diagonal
map. Apply [coherence of retracts](coherent-retract.md). $\blacksquare$
