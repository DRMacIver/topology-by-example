---
name: 'A compact dense transversal'
order: 1
status: lean
lean: TopologyByExample.FiniteRows.transversal
---
## Statement

The transversal $K=\mathbb R\times\{0\}$ is
[compact](../../../properties/compact.md) and dense and has the
[cofinite topology](../../../properties/has-cofinite-topology.md).

## Proof

It meets each row exactly once, so the
[compactness criterion](../../../theorems/finite-row-complements.md)
applies. Every nonempty open set contains all but finitely many points
of $K$, so $K$ is dense and every nonempty relatively open set is
cofinite. Conversely every finite subset of $K$ is closed by the
[$T_1$ property](../t1.md). $\blacksquare$
