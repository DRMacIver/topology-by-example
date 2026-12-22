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
  witnesses: certificates/biconnected-polish-spaces/witnesses.json
  allow_unresolved: true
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

Twelve of the 35 combinations with a dispersion point have examples.
Four roots give four dimension ranges. The trees over
[the natural numbers](../spaces/marker-tree-nat-triple/index.md) have
[dimension one](../spaces/marker-tree-nat-triple/results/dimension.md). Those over
[a finite-dimensional section](../spaces/marker-tree-cut-triple/index.md)
have [dimension two](../spaces/marker-tree-cut-triple/results/dimension.md). Those over
[a sum of sections](../spaces/marker-tree-sum-triple/index.md)
have infinite dimension and are countable-dimensional. The trees over
[the full Rubin–Schori–Walsh–Pol space](../spaces/marker-tree-rsw-triple/index.md)
fail weak infinite dimensionality.

In each range a single tree gives a rigid space. With two or three
sheets the group is uncountable. Each homeomorphism fixes the point
at infinity and acts by a [permutation of the sheets](../spaces/marker-tree-rsw-triple/results/sheet-action.md)
at every point of the tree. Two sheets give an abelian group. Three
sheets admit noncommuting permutations even when the permutation is
constant over the tree. The
[complete Erdős dispersion space](../spaces/complete-erdos-dispersion-space/index.md)
also realises the nonabelian case of dimension at most one.

## A conditional example

Under
[Vidnyánszky's coanalytic induction principle](../axioms/vidnyanszky-coanalytic-induction.md)
(which holds in $V = L$), the
[Polish biconnected space without a dispersion point ($V = L$)](../spaces/polish-biconnected-vl/index.md)
realises a nondegenerate biconnected Polish space without a dispersion point (with dimension and
homeomorphism-group coordinates currently unsettled).

## Status of the classification

The 113 remaining combinations comprise 23 with a dispersion point and
90 without one. These are gaps in this classification. Some may have
known examples or exclusions in the literature.
