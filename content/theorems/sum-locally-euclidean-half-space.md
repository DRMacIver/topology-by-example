---
name: A sum of two spaces that are locally a Euclidean half-space is locally a Euclidean half-space
kind: transfer
operator: sum
clauses:
  - [~arg1.locally-euclidean-half-space, ~arg2.locally-euclidean-half-space, result.locally-euclidean-half-space]
status: lean
lean: TopologyByExample.LocalModels.sum
---
## Statement

A sum of two spaces that are locally a Euclidean half-space is locally a Euclidean half-space.

## Proof

Each summand is open in the sum. A chart in the summand containing the point is therefore also a chart in the sum. $\blacksquare$
