---
name: "An intrinsic characterisation of Euclidean subspaces"
kind: general
concerns: {properties: [second-countable, metrizable, finite-dimensional, embeddable-in-euclidean-space]}
status: lean
lean: TopologyByExample.EuclideanRecognition.iff_euclidean
---
## Statement

A space is homeomorphic to a subspace of some $\mathbb R^d$ if and only
if it is metrizable, second countable and of finite covering dimension.

## Proof

Every Euclidean subspace is
[metrizable](embeddable-in-euclidean-space-implies-metrizable.md),
[second countable](embeddable-in-euclidean-space-implies-second-countable.md)
and [finite-dimensional](embeddable-in-euclidean-space-implies-finite-dimensional.md).
The [embedding theorem](finite-dimensional-second-countable-metrizable-implies-embeddable-in-euclidean-space.md)
gives the converse. $\blacksquare$
