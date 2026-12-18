---
name: 'Euclidean charts give half-space charts'
kind: implication
hypotheses: [locally-euclidean]
conclusion: locally-euclidean-half-space
status: lean
lean: TopologyByExample.LocalModels.Variable.withBoundary
cross_ids:
  pi-base: [T000774]
---
## Statement

Every locally Euclidean space is locally a Euclidean half-space.

## Proof

In each chart of positive dimension, exponentiate the last coordinate.
This identifies the chart image with an open subset of the interior of the
corresponding half-space. In dimension zero both models are singletons.
$\blacksquare$
