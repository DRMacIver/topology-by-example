---
name: Biconnected Polish spaces
ambient:
- biconnected
- completely-metrizable
- separable
- nondegenerate
properties:
- has-dispersion-point
- dim-at-most-one
- finite-dimensional
- countable-dimensional
- weakly-infinite-dimensional
- rigid
- finite-homeomorphism-group
- countable-homeomorphism-group
- abelian-homeomorphism-group
- homeomorphism-fixed-point-property
- homogeneous
- countable-dense-homogeneous
order: 15
sparse:
  certificate: certificates/biconnected-polish-spaces/manifest.json
  allow_unresolved: true
lean:
  module: TopologyByExample.Slices.BiconnectedPolishSpaces.StudyClassification
  correctness: TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.classify_correct
  coverage: TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.topology_cover
  bounds: TopologyByExample.Slices.BiconnectedPolishSpaces.Classification.bounds
---
This work-in-progress collection investigates twelve structural, dimensional, and symmetry
properties of [nondegenerate](../properties/nondegenerate.md)
[biconnected](../properties/biconnected.md)
[completely metrizable](../properties/completely-metrizable.md)
[separable](../properties/separable.md) (Polish) spaces, organised into three groups:

- one dispersion property:
  [has a dispersion point](../properties/has-dispersion-point.md);
- four dimension properties:
  [covering dimension at most one](../properties/dim-at-most-one.md),
  [finite-dimensional](../properties/finite-dimensional.md),
  [countable-dimensional](../properties/countable-dimensional.md) and
  [weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md);
- seven symmetry and homeomorphism-group properties:
  [rigid](../properties/rigid.md),
  [finite homeomorphism group](../properties/finite-homeomorphism-group.md),
  [countable homeomorphism group](../properties/countable-homeomorphism-group.md),
  [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
  [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md),
  [homogeneous](../properties/homogeneous.md) and
  [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

Under the ambient hypothesis of a nondegenerate biconnected Polish space, many classical
topological invariants are already forced: every such space is connected, punctiform, totally
path disconnected, nowhere locally compact, Baire, of cardinality $\mathfrak{c}$, and
[has a countable dispersion set](../properties/has-countable-dispersion-set.md), while none can
be compact, weakly locally compact, $\sigma$-compact, locally connected, path connected,
contractible, scattered, linearly orderable, or embeddable in the real line. Implications among
the twelve studied properties restrict every nondegenerate biconnected Polish space to a cover of
125 candidate combinations: 35 with a dispersion point and 90 without a dispersion point.

## Examples in ZFC

In ZFC, 1 of the 125 candidate combinations is currently realised by the
[complete Erdős dispersion space](../spaces/complete-erdos-dispersion-space/index.md), which
has a dispersion point, covering dimension at most one, and an uncountable non-abelian
homeomorphism group fixing the dispersion point. Additional nondegenerate biconnected Polish
spaces — including the [two-point Erdős dispersion double](../spaces/dispersion-point-double/index.md),
the [clopen dispersion tree](../spaces/clopen-dispersion-tree/index.md), and the
[high-dimensional dispersion Polish space](../spaces/high-dim-dispersion-polish-space/index.md) —
populate partial profiles across the dimension and puncture hierarchies. On the dispersion-free
side, under
[Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md)
(which holds in $V = L$), the
[Polish biconnected space without a dispersion point ($V = L$)](../spaces/polish-biconnected-vl/index.md)
realises a nondegenerate biconnected Polish space without a dispersion point (with dimension and
homeomorphism-group coordinates currently unsettled).

## Status of the classification

This is a work-in-progress partial classification: 1 of the 125 candidate combinations is realised
in ZFC and 124 candidate combinations remain unresolved. An unresolved candidate records only the
absence of an example or refutation here, not an open problem in the literature.
