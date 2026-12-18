---
name: "Finite covering dimension implies local compactness for real vector topologies"
kind: implication
hypotheses: [real-tvs-topology, finite-dimensional]
conclusion: locally-compact
status: lean
lean: TopologyByExample.VectorRecognition.localCompact_of_finite
---
## Statement

A [real topological vector space](../properties/real-tvs-topology.md)
of [finite covering dimension](../properties/finite-dimensional.md)
is [locally compact](../properties/locally-compact.md).

## Proof

Use the [product description](finite-dimensional-real-tvs-product.md).
Each point of $\mathbb R^n$ has a neighbourhood basis of compact sets.
Taking their products with the entire indiscrete factor gives a
neighbourhood basis of compact sets in the product. $\blacksquare$
