---
name: "Real vector topologies with finite covering dimension give manifolds under T₀"
kind: implication
hypotheses: [t0, real-tvs-topology, finite-dimensional]
conclusion: topological-manifold
status: lean
lean: TopologyByExample.VectorRecognition.manifold_of_finite
---
## Statement

A [$T_0$](../properties/t0.md)
[real topological vector space](../properties/real-tvs-topology.md)
with [finite covering dimension](../properties/finite-dimensional.md) is a
[topological manifold](../properties/topological-manifold.md).

## Proof

By the [product description](finite-dimensional-real-tvs-product.md),
the space is the product of a Euclidean space and an indiscrete factor.
The $T_0$ assumption forces the latter to be a singleton.
A Euclidean space is Hausdorff and second countable, and one chart
covers it. $\blacksquare$
