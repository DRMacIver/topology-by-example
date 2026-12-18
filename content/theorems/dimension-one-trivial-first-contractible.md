---
name: "A contraction criterion for one-dimensional separable metric spaces"
kind: implication
hypotheses: [metrizable, dim-at-most-one, connected, locally-path-connected, separable, trivial-first-homology, ~empty-space-property]
conclusion: contractible
status: lean
lean: TopologyByExample.DendriteCriteria.contractible_of_trivial
---
## Statement

A nonempty connected locally path connected separable metrizable space
$X$ of dimension at most one with $H_1(X;\mathbb Z)=0$ is
[contractible](../properties/contractible.md).

## Proof

First homology [excludes circles](dimension-one-homology-detects-circles.md),
so we may [contract along unique arcs](no-circle-contraction.md). $\blacksquare$
