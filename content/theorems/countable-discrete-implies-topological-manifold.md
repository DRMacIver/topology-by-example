---
name: Countable discrete spaces are topological manifolds
kind: implication
hypotheses: [countable, discrete]
conclusion: topological-manifold
status: lean
lean: TopologyByExample.LocalModels.discrete_manifold
---
## Statement

Every [countable](../properties/countable.md) [discrete](../properties/discrete.md)
space is a [topological manifold](../properties/topological-manifold.md).

## Proof

It is Hausdorff, the singletons form a countable basis, and it
has [charts of dimension zero](discrete-implies-locally-n-euclidean.md). $\blacksquare$
