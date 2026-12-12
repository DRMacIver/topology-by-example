---
name: A sum of two spaces that are locally Euclidean is locally Euclidean
kind: transfer
operator: sum
clauses:
  - [~arg1.locally-euclidean, ~arg2.locally-euclidean, result.locally-euclidean]
status: lean
lean: TopologyByExample.LocalModels.sum
---
## Statement

A sum of two spaces that are locally Euclidean is locally Euclidean.

## Proof

Each summand is open in the sum. A chart in the summand containing the point is therefore also a chart in the sum. $\blacksquare$
