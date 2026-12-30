---
name: Crowded anticompact T₀ spaces are nowhere locally compact
kind: implication
hypotheses: [t0, anticompact, ~has-isolated-point]
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.ColourGraph.nowhere_locally_compact
---
## Statement

An [anticompact](../properties/anticompact.md) [$T_0$](../properties/t0.md)
space without [isolated points](../properties/has-isolated-point.md) is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

If some compact set had nonempty interior, it would be finite by
anticompactness. Take a minimal nonempty open subset of this finite
set. Two distinct points in it could be distinguished by an open
set, yielding a proper nonempty open subset by intersection.
Thus the minimal open set would be an isolated point. $\blacksquare$
