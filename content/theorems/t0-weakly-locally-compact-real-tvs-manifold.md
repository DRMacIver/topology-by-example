---
name: "Real vector topologies with a compact neighbourhood at every point give manifolds under T₀"
kind: implication
hypotheses: [t0, real-tvs-topology, weakly-locally-compact]
conclusion: topological-manifold
status: lean
lean: TopologyByExample.VectorRecognition.manifold_of_localCompact
---
## Statement

A [$T_0$](../properties/t0.md)
[real topological vector space](../properties/real-tvs-topology.md)
with [a compact neighbourhood at every point](../properties/weakly-locally-compact.md) is a
[topological manifold](../properties/topological-manifold.md).

## Proof

The $T_0$ assumption makes the additive group Hausdorff.
Riesz's theorem gives a finite basis. Coordinates in this basis are
a homeomorphism onto $\mathbb R^n$.
A Euclidean space is Hausdorff and second countable, and one chart
covers it. $\blacksquare$
