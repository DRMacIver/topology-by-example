---
name: 'Hereditary separability of the lower power when $\mathfrak b=\aleph_1$'
order: 14
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.hereditarilySeparable_power
axioms: [bounding-number-aleph-one]
---
## Statement

Assume [$\mathfrak b=\aleph_1$](../../../axioms/bounding-number-aleph-one.md). For $n\geq0$ the power $X_n^n$ is [hereditarily separable](../../../properties/hereditarily-separable.md).

## Proof

By the [density bound for subspaces](subspace-density.md) each subspace has a dense subset of size less than $\mathfrak b=\aleph_1$, hence a countable dense subset. $\blacksquare$
