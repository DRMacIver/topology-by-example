---
name: 'Hereditary Lindelöfness of the lower power when $\mathfrak b=\aleph_1$'
order: 15
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.hereditarilyLindelof_power
axioms: [bounding-number-aleph-one]
---
## Statement

Assume [$\mathfrak b=\aleph_1$](../../../axioms/bounding-number-aleph-one.md). For $n\geq0$ the power $X_n^n$ is [hereditarily Lindelöf](../../../properties/hereditarily-lindelof.md).

## Proof

Write an open cover of a subspace as the traces of open sets in the power. By the [subcover bound](subcovers.md) fewer than $\mathfrak b=\aleph_1$ of these sets cover the subspace. Their traces give a countable subcover. $\blacksquare$
