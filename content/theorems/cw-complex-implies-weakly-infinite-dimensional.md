---
name: CW-complexes are weakly infinite-dimensional
kind: implication
hypotheses: [cw-complex]
conclusion: weakly-infinite-dimensional
status: lean
lean: TopologyByExample.CWComplexes.weaklyInfiniteDimensional
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

## Proof

Use the [countable closed cover](cw-complex-closed-euclidean-layers.md)
by products $I\times K$ of discrete spaces with compact Euclidean
subspaces. Each $K$ is [countable-dimensional](embeddable-in-euclidean-space-implies-countable-dimensional.md)
and, being second countable and metrizable, is therefore
[weakly infinite-dimensional](countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional.md).
So is [each product](product-discrete-weakly-infinite-dimensional.md).
Since a CW-complex is [perfectly normal](cw-complex-implies-perfectly-normal.md),
it is [completely normal](perfectly-normal-implies-completely-normal.md).
The [closed cover theorem](weakly-infinite-dimensional-closed-cover.md)
finishes the proof. $\blacksquare$
