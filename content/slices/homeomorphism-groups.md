---
name: Homeomorphism groups
ambient:
- t0
properties:
- rigid
- finite-homeomorphism-group
- countable-homeomorphism-group
- abelian-homeomorphism-group
- torsion-homeomorphism-group
- compact-open-homeo-group
- homogeneous
- bihomogeneous
- strongly-2-homogeneous
- uniquely-homogeneous
- finitely-many-orbits
- open-orbits
- homeomorphism-fixed-point-property
- strongly-locally-homogeneous
- countable-dense-homogeneous
- admits-topological-group-structure
- t1
- t2
- compact
- connected
- metrizable
- discrete
- finite
order: 12
sparse:
  certificate: certificates/homeomorphism-groups/manifest.json
  allow_unresolved: true
lean:
  module: TopologyByExample.Slices.HomeomorphismGroups.StudyClassification
  correctness: TopologyByExample.Slices.HomeomorphismGroups.Classification.classify_correct
  coverage: TopologyByExample.Slices.HomeomorphismGroups.Classification.topology_cover
  bounds: TopologyByExample.Slices.HomeomorphismGroups.Classification.bounds
---
This work-in-progress collection investigates twenty-three properties centred on
the autohomeomorphism group $\operatorname{Homeo}(X)$ of a [$T_0$](../properties/t0.md)
topological space, organised into four groups:

- six size, algebraic, and topological-group properties of $\operatorname{Homeo}(X)$:
  [rigid](../properties/rigid.md),
  [finite homeomorphism group](../properties/finite-homeomorphism-group.md),
  [countable homeomorphism group](../properties/countable-homeomorphism-group.md),
  [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
  [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md), and
  [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md);
- seven transitivity, orbit, and fixed-point properties:
  [homogeneous](../properties/homogeneous.md),
  [bihomogeneous](../properties/bihomogeneous.md),
  [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md),
  [uniquely homogeneous](../properties/uniquely-homogeneous.md),
  [finitely many orbits](../properties/finitely-many-orbits.md),
  [open orbits](../properties/open-orbits.md), and
  [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md);
- three local-homogeneity, dense-subset, and groupability properties:
  [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
  [countable dense homogeneous](../properties/countable-dense-homogeneous.md), and
  [admits a topological group structure](../properties/admits-topological-group-structure.md);
- seven standard topological context properties:
  [$T_1$](../properties/t1.md), [Hausdorff](../properties/t2.md),
  [compact](../properties/compact.md), [connected](../properties/connected.md),
  [metrizable](../properties/metrizable.md), [discrete](../properties/discrete.md), and
  [finite](../properties/finite.md).

Under the ambient $T_0$ hypothesis, implications among these twenty-three properties
— including Arens's compact-open topological group theorems, Ford's strong local
homogeneity theorem, finite-orbit and open-orbit obstructions, and subsingleton
collapses — restrict every $T_0$ space to a cover of 3293 candidate combinations.

For example, a [countable homeomorphism group and finitely many orbits force countability](../theorems/countable-homeo-finitely-many-orbits-implies-countable.md).
Under countable dense homogeneity this forces [discreteness](../theorems/countable-not-discrete-not-cdh.md),
and then the countable homeomorphism group forces [finiteness](../theorems/discrete-countable-homeo-implies-finite.md).

## Examples in ZFC

In ZFC, 93 of the 3293 candidate combinations are currently realised by named $T_0$
spaces and operator constructions built from them, spanning finite and discrete models
([two-point discrete space](../spaces/finite-discrete/index.md),
[three-point discrete space](../spaces/three-point-discrete/index.md),
[Sierpiński space](../spaces/sierpinski-space/index.md),
[Sierpiński square](../spaces/sierpinski-square/index.md),
[Sierpiński cube](../spaces/sierpinski-cube/index.md),
[four-point crown](../spaces/four-point-crown/index.md)), right-order and cofinite/cocountable
topologies ([right order integers](../spaces/right-order-integers/index.md),
[right order reals](../spaces/right-order-reals/index.md),
[cofinite topology on $\mathbb{N}$](../spaces/cofinite-naturals/index.md),
[cocountable topology on $\mathbb{R}$](../spaces/cocountable-reals/index.md)),
manifolds, continua, and zero-dimensional metric spaces
([circle](../spaces/circle/index.md), [two-sphere](../spaces/sphere/index.md),
[dyadic solenoid](../spaces/dyadic-solenoid/index.md),
[real line](../spaces/real-line/index.md),
[unit interval](../spaces/unit-interval/index.md),
[half-open interval](../spaces/half-open-interval/index.md),
[Cantor set](../spaces/cantor-set/index.md),
[Baire space](../spaces/baire-space/index.md),
[rational numbers](../spaces/rationals/index.md)), and rigid dendrites with their
disjoint sums and extensions
([rigid square](../spaces/rigid-square/index.md),
[sum of two rigid compact dendrites](../spaces/two-rigid-dendrites/index.md),
[sum of three rigid compact dendrites](../spaces/three-rigid-dendrites/index.md),
[sum of two open rigid dendrites](../spaces/two-open-rigid-dendrites/index.md),
[sum of three open rigid dendrites](../spaces/three-open-rigid-dendrites/index.md)).

[Van Mill’s Boolean group](../spaces/van-mill-boolean-group/index.md)
has just one orbit. Its homeomorphisms are all
[translations](../spaces/van-mill-boolean-group/results/translations.md)
and square to the identity, yet the group has
[cardinality continuum](../spaces/van-mill-boolean-group/results/cardinality.md).
Removing a point leaves a [rigid space](../spaces/punctured-van-mill-group/rigid.md).

## Status of the classification

This is a work-in-progress partial classification: 93 of the 3293 candidate combinations
are realised in ZFC and 3200 candidate combinations remain unresolved. An unresolved
candidate records only the absence of an example or refutation here, not an open problem
in the literature.
