---
name: 'Discrete spaces have zero-dimensional charts'
kind: implication
hypotheses: [discrete]
conclusion: locally-n-euclidean
status: lean
lean: TopologyByExample.LocalModels.fixed_zero
cross_ids:
  pi-base: [T000437]
---
## Statement

Every discrete space is locally $n$-Euclidean for $n=0$.

## Proof

Each point has its singleton as an open neighbourhood, homeomorphic to $\mathbb R^0$.
$\blacksquare$
