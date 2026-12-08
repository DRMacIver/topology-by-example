---
name: Polish spaces
ambient:
- completely-metrizable
- separable
properties:
- connected
- path-connected
- locally-connected
- biconnected
- has-dispersion-point
- totally-path-disconnected
- totally-disconnected
- totally-separated
- zero-dimensional
- scattered
- discrete
- punctiform
- has-countable-dispersion-set
- contractible
- fixed-point-property
- compact
- locally-compact
- sigma-compact
- nowhere-locally-compact
- has-isolated-point
- homogeneous
- bihomogeneous
- countable-dense-homogeneous
- admits-topological-group-structure
- rigid
- linearly-orderable
- embeddable-in-real-line
- dim-at-most-one
- finite-dimensional
- countable-dimensional
- weakly-infinite-dimensional
order: 10
sparse:
  certificate: certificates/polish-spaces/manifest.json
  allow_unresolved: true
lean:
  module: TopologyByExample.Slices.PolishSpaces.StudyClassification
  correctness: TopologyByExample.Slices.PolishSpaces.Classification.classify_correct
  coverage: TopologyByExample.Slices.PolishSpaces.Classification.topology_cover
  bounds: TopologyByExample.Slices.PolishSpaces.Classification.bounds
---
This work-in-progress collection investigates thirty-one properties of
[completely metrizable](../properties/completely-metrizable.md)
[separable](../properties/separable.md) (Polish) spaces, organised into five groups:

- eleven connectedness and disconnectedness properties:
  [connected](../properties/connected.md), [path connected](../properties/path-connected.md),
  [locally connected](../properties/locally-connected.md),
  [biconnected](../properties/biconnected.md),
  [has a dispersion point](../properties/has-dispersion-point.md),
  [totally path disconnected](../properties/totally-path-disconnected.md),
  [totally disconnected](../properties/totally-disconnected.md),
  [totally separated](../properties/totally-separated.md),
  [zero-dimensional](../properties/zero-dimensional.md),
  [scattered](../properties/scattered.md) and [discrete](../properties/discrete.md);
- four Polish connectedness and homotopy properties:
  [punctiform](../properties/punctiform.md),
  [has a countable dispersion set](../properties/has-countable-dispersion-set.md),
  [contractible](../properties/contractible.md) and
  [fixed-point property](../properties/fixed-point-property.md);
- five compactness and local structure properties:
  [compact](../properties/compact.md), [locally compact](../properties/locally-compact.md),
  [$\sigma$-compact](../properties/sigma-compact.md),
  [nowhere locally compact](../properties/nowhere-locally-compact.md) and
  [has an isolated point](../properties/has-isolated-point.md);
- five homogeneity and group-structure properties:
  [homogeneous](../properties/homogeneous.md), [bihomogeneous](../properties/bihomogeneous.md),
  [countable dense homogeneous](../properties/countable-dense-homogeneous.md),
  [admits a topological group structure](../properties/admits-topological-group-structure.md) and
  [rigid](../properties/rigid.md);
- six order and dimension properties:
  [linearly orderable](../properties/linearly-orderable.md),
  [embeddable in the real line](../properties/embeddable-in-real-line.md),
  [covering dimension at most one](../properties/dim-at-most-one.md),
  [finite-dimensional](../properties/finite-dimensional.md),
  [countable-dimensional](../properties/countable-dimensional.md) and
  [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md).

Every Polish space is second countable, paracompact, perfectly normal, Baire and hereditarily
Lindelöf; restricting to this ambient class collapses the standard separation, countability and
covering hierarchies and concentrates attention on homotopy, local compactness, homogeneity,
groupability, orderability and infinite-dimensional theory. Implications among these thirty-one
properties restrict every Polish space to a cover of 13566 candidate combinations.

## Examples in ZFC

In ZFC, 7 of the 13566 candidate combinations are currently realised by the seed examples listed
below: the [empty space](../spaces/empty-space/index.md), the
[one-point space](../spaces/one-point-space/index.md), the
[two-point discrete space](../spaces/finite-discrete/index.md), the
[discrete natural numbers](../spaces/discrete-naturals/index.md), the
[unit interval](../spaces/unit-interval/index.md), the
[half-open interval](../spaces/half-open-interval/index.md) and the
[real line](../spaces/real-line/index.md).

## Status of the classification

This is a work-in-progress partial classification: 7 of the 13566 candidate combinations are
realised in ZFC and 13559 candidate combinations remain unresolved. An unresolved candidate records
only the absence of an example or refutation here, not an open problem in the literature.
