---
name: 'Euclidean charts give half-space charts in the same dimension'
kind: implication
hypotheses: [locally-n-euclidean]
conclusion: locally-n-euclidean-half-space
status: lean
lean: TopologyByExample.LocalModels.half_fixed_of_fixed
---
## Statement

Every [locally $n$-Euclidean](../properties/locally-n-euclidean.md) space
is [locally an $n$-dimensional Euclidean half-space](../properties/locally-n-euclidean-half-space.md).

## Proof

For $n>0$ the map $(x,t)\mapsto(x,e^t)$ identifies
$\mathbb R^{n-1}\times\mathbb R$ with the interior of $H^n$.
Compose each chart with this open embedding. For $n=0$ the two models
are the same one-point space. $\blacksquare$
