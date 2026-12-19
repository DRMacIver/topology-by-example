---
name: Sequentiality and the Fréchet–Urysohn property on a compact domain
kind: general
concerns: {properties: [compact, t2, scattered, metrizable, totally-path-disconnected, sequential, frechet-urysohn]}
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.sequential_iff_frechet_iff_scattered
references:
  - {source: sakai-2003-function-spaces, locator: 'p. 44', note: 'Compact case for continuous real functions'}
---
## Statement

Let $K$ be a [compact Hausdorff space](../properties/compact.md).
Let $Y$ be [metrizable](../properties/metrizable.md) with a
[nonconstant path](../properties/totally-path-disconnected.md), for
example the [real line](../spaces/real-line/index.md). The following
conditions are equivalent.

* $K$ is [scattered](../properties/scattered.md).
* The [pointwise function space](../operators/pointwise-function-space.md)
  $C_p(K,Y)$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md).
* $C_p(K,Y)$ is [sequential](../properties/sequential.md).

## Proof

For a [compact scattered domain](pointwise-function-space-compact-scattered.md),
a countable family of functions has countable joint image, giving the
Fréchet–Urysohn property. This implies sequentiality, since any point in
the closure of a set is then the limit of a sequence in the set. Finally,
[sequentiality forces scatteredness](pointwise-function-space-sequential-scattered.md).
$\blacksquare$
