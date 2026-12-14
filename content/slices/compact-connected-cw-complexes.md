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

The nineteen properties give $2^{19}$ possible truth assignments. The known
implications leave 501 candidates. Examples in ZFC realise 87 distinct
combinations, so the number of realisable combinations is between **87 and 501**.
The remaining 414 candidates have neither an example nor an exclusion here.

## Covering dimension at most one

All eight combinations in this range are realised. They include the
[empty space](../spaces/empty-space/index.md), the
[one-point space](../spaces/one-point-space/index.md), the
[closed interval](../spaces/unit-interval/index.md) and the
[circle](../spaces/circle/index.md). The other four illustrate how the
placement of branch points affects fixed points. The
[tadpole](../spaces/tadpole/index.md) and the
[figure-eight](../spaces/figure-eight/index.md) each have a unique branch
point. The [twin-tailed circle](../spaces/twin-tailed-circle/index.md) and
the [theta graph](../spaces/theta-graph/index.md) each admit a homeomorphism
that moves every point.

## Higher dimensions

A [rationally acyclic compact CW-complex has the fixed-point property](../theorems/cw-compact-rationally-acyclic-implies-fixed-point-property.md).
The [real projective plane](../spaces/real-projective-plane/index.md)
illustrates this even though its first integral homology group has order two.
Both it and the [two-sphere](../spaces/sphere/index.md) have nonzero Euler
characteristic and fail to be contractible. Neither can be an H-space, since
[a noncontractible compact connected CW H-space has Euler characteristic zero](../theorems/cw-compact-connected-h-space-not-contractible-implies-euler-zero.md).

The [oscillating mapping cylinder](../spaces/oscillating-cylinder/index.md)
has a finite cell structure and infinitely many homeomorphism orbits.
Attaching it to a [torus](../spaces/torus/index.md) at a single point gives
[a space of the same homotopy type](../spaces/torus-oscillating-wedge/index.md)
in which every homeomorphism fixes the attachment point, but some continuous
self-maps have no fixed point.
