---
name: 'Euclidean charts give half-space charts in the same dimension'
kind: implication
hypotheses: [locally-n-euclidean]
conclusion: locally-n-euclidean-half-space
status: lean
lean: TopologyByExample.LocalModels.Fixed.withBoundary
cross_ids:
  pi-base: [T000775]
---
## Statement

Every locally $n$-Euclidean space is locally an $n$-dimensional Euclidean half-space.

## Proof

For $n>0$ the map $(u,t)\mapsto(u,e^t)$ identifies $\mathbb R^n$ with the
interior of $\mathbb R^{n-1}\times[0,\infty)$. Compose each chart with
this map. For $n=0$ the models coincide.
$\blacksquare$
