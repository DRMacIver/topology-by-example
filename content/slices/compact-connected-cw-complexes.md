---
name: Compact connected CW-complexes
ambient:
- cw-complex
- connected
- compact
properties:
- contractible
- simply-connected
- abelian-fundamental-group
- finite-fundamental-group
- torsion-free-fundamental-group
- aspherical
- h-space
- acyclic
- rationally-acyclic
- trivial-first-homology
- torsion-free-homology
- euler-characteristic-zero
- fixed-point-property
- subsingleton
- dim-at-most-one
- homogeneous
- admits-topological-group-structure
- finitely-many-orbits
- homeomorphism-fixed-point-property
order: 13
sparse:
  certificate: certificates/compact-connected-cw-complexes/manifest.json
  allow_unresolved: true
lean:
  module: TopologyByExample.Slices.CompactConnectedCWComplexes.StudyClassification
  correctness: TopologyByExample.Slices.CompactConnectedCWComplexes.Classification.classify_correct
  coverage: TopologyByExample.Slices.CompactConnectedCWComplexes.Classification.topology_cover
  bounds: TopologyByExample.Slices.CompactConnectedCWComplexes.Classification.bounds
---
This work-in-progress collection investigates nineteen algebraic, dimensional, and
symmetry properties of [compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complexes](../properties/cw-complex.md) (equivalently, finite connected CW-complexes),
organised into three groups:

- seven homotopy and fundamental-group properties:
  [contractible](../properties/contractible.md),
  [simply connected](../properties/simply-connected.md),
  [abelian fundamental group](../properties/abelian-fundamental-group.md),
  [finite fundamental group](../properties/finite-fundamental-group.md),
  [torsion-free fundamental group](../properties/torsion-free-fundamental-group.md),
  [aspherical](../properties/aspherical.md), and
  [admits an H-space structure](../properties/h-space.md);
- six homology, Euler characteristic, and fixed-point properties:
  [acyclic](../properties/acyclic.md),
  [rationally acyclic](../properties/rationally-acyclic.md),
  [trivial first homology](../properties/trivial-first-homology.md),
  [torsion-free homology](../properties/torsion-free-homology.md),
  [Euler characteristic zero](../properties/euler-characteristic-zero.md), and
  [fixed-point property](../properties/fixed-point-property.md);
- six dimension and homeomorphism-group properties:
  [subsingleton](../properties/subsingleton.md),
  [covering dimension at most one](../properties/dim-at-most-one.md),
  [homogeneous](../properties/homogeneous.md),
  [admits a topological group structure](../properties/admits-topological-group-structure.md),
  [finitely many orbits](../properties/finitely-many-orbits.md), and
  [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

Several further properties are completely resolved by the compact connected CW-complex
ambient hypothesis itself — including local compactness, normality, and the compact-open
topological homeomorphism group property (inherited from compact Hausdorff spaces), as
well as separability, complete metrizability, finite covering dimension, finitely
generated fundamental group, finitely generated homology, the equivalence of rigidity
with having at most one point, and the equivalence of strong local homogeneity with
homogeneity — and are therefore omitted from the nineteen-property classification.

Under the ambient compact connected CW-complex hypothesis, implications among these
nineteen properties — including the Hurewicz and Mayer–Vietoris homology constraints,
the classification of compact connected $1$-dimensional CW-complexes (finite connected
graphs) via bouquet homotopy equivalences, fixed-point dichotomies, and the
characterisation of homogeneous finite graphs as the circle, together with H-space and
symmetry obstructions — restrict every compact connected CW-complex to a cover of
1228 candidate combinations.

## Examples in ZFC

In ZFC, 16 of the 1228 candidate combinations are currently realised by named compact
connected CW-complexes and products built from them, spanning subsingletons
([empty space](../spaces/empty-space/index.md),
[one-point space](../spaces/one-point-space/index.md)), contractible cells
([unit interval](../spaces/unit-interval/index.md),
[closed unit square](../spaces/closed-square/index.md)), compact $1$-dimensional graphs
([circle](../spaces/circle/index.md),
[tadpole](../spaces/tadpole/index.md),
[figure-eight](../spaces/figure-eight/index.md)), compact Lie groups and products
([torus](../spaces/torus/index.md),
[three-sphere](../spaces/three-sphere/index.md),
[real projective $3$-space](../spaces/real-projective-three-space/index.md),
[product of the circle and the three-sphere](../spaces/circle-cross-three-sphere/index.md),
[product of the circle and real projective $3$-space](../spaces/circle-cross-rp3/index.md)),
and manifolds with boundary or attached stems
([closed annulus](../spaces/closed-annulus/index.md),
[torus with an attached interval](../spaces/torus-stick/index.md),
[three-sphere with an attached interval](../spaces/three-sphere-stick/index.md),
[real projective $3$-space with an attached interval](../spaces/rp3-stick/index.md)).

## Status of the classification

This is a work-in-progress partial classification: 16 of the 1228 candidate combinations
are realised in ZFC and 1212 candidate combinations remain unresolved. An unresolved
candidate records only the absence of an example or refutation here, not an open problem
in the literature.
