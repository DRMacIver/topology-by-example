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
  witnesses: certificates/homeomorphism-groups/witnesses.json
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

In compact connected metrizable spaces, countable dense homogeneity
[implies strong $2$-homogeneity](../theorems/compact-connected-metrizable-cdh-implies-strongly-2-homogeneous.md).
After one point has been moved, its stabiliser can move the second point
anywhere in the complement.

A [countable homeomorphism group and finitely many orbits force countability](../theorems/countable-homeo-finitely-many-orbits-implies-countable.md).
Under countable dense homogeneity this forces [discreteness](../theorems/countable-not-discrete-not-cdh.md),
and then the countable homeomorphism group forces [finiteness](../theorems/discrete-countable-homeo-implies-finite.md).

## Examples in ZFC

The examples include named $T_0$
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

## Prescribing the homeomorphisms

Several constructions start from a group of permutations and choose a topology whose
homeomorphisms are exactly these permutations. For a countable permutation group satisfying some
conditions, the [marked](../families/marked-contact-topologies/index.md),
[escaping](../families/escaping-contact-topologies/index.md) and
[fused](../families/fused-contact-topologies/index.md) contact topologies do this on the
underlying countable set. The [periodic motion spaces](../families/periodic-motion-spaces/index.md)
and the [almost disjoint motion spaces](../families/almost-disjoint-motion-spaces/index.md) give
periodic groups and spaces with local motions.

Graphs of suitable functions give [uniquely homogeneous](../properties/uniquely-homogeneous.md)
connected spaces. The [additive](../families/additive-transversal-graphs/index.md) and
[quadratic](../families/quadratic-transversal-graphs/index.md) transversal graphs include metrizable
ones whose homeomorphisms are all periodic.

## Homeomorphisms of sums

Two [rigid](../properties/rigid.md) spaces can have a
[sum with a countably infinite discrete group](../theorems/finite-chain-swaps.md).
A point can cross between summands precisely when it has a
[matching clopen neighbourhood](../theorems/sum-clopen-match.md)
on the other side. This gives criteria for
[rigidity](../theorems/sum-clopen-match-rigid.md) and
[commutativity](../theorems/sum-clopen-match-abelian.md).
For two rigid summands the group is precisely the family of
[matching clopen sets under symmetric difference](../theorems/sum-rigid-group-matching-clopens.md).
If the group is abelian, each orbit crossing the partition consists of
[exactly two points](../theorems/abelian-clopen-orbit-pair.md).

The [possible inverse images of a summand](../theorems/sum-clopen-traces.md)
also control the size of the group. When each summand has only finitely
many clopen sets, the group of the sum is
[finite](../theorems/sum-finite-clopens-finite-homeomorphism-group.md)
or [torsion](../theorems/sum-finite-clopens-torsion-homeomorphism-group.md)
exactly when both summand groups have the corresponding property.
When each summand has at most countably many clopen sets, the group
of the sum is [countable](../theorems/sum-countable-clopens-countable-homeomorphism-group.md)
if and only if both summand groups are countable.

There is another way to control this group. If just one summand is
connected, the subgroup preserving both summands has
[at most two double cosets](../theorems/sum-connected-double-cosets.md).
In particular, [finiteness](../theorems/sum-connected-finite-homeomorphism-group.md)
and [countability](../theorems/sum-connected-countable-homeomorphism-group.md)
pass from both groups to the group of the sum. So do
[torsion](../theorems/sum-connected-torsion-homeomorphism-group.md)
and [continuity of the group operations](../theorems/sum-connected-compact-open-homeo-group.md)
in the compact-open topology.
Having finitely many orbits [passes to any sum of two spaces](../theorems/sum-finitely-many-orbits.md).
A connected summand gives the [converse](../theorems/sum-connected-finitely-many-orbits.md).

## Status of the classification

The classification is partial. A combination left unresolved may still
have a known example or obstruction in the literature.

Each unanswered combination entails a shorter existence question.
For instance, if the homeomorphism group is
[countable](../properties/countable-homeomorphism-group.md) with an element of
[infinite order](../properties/torsion-homeomorphism-group.md) and the space is
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md),
then one already has to decide whether
[these three requirements can hold together](../problems/homeomorphism-groups-after-punctures.md).
Any two of them can. An infinite discrete space has local motions and a homeomorphism of infinite
order. A singleton has local motions and a finite group. The
[affine order](../spaces/affine-order/index.md) has a countable group containing translations of
infinite order.

For every question used here, every proper subcollection of its signed
conditions has an example, keeping $T_0$ throughout. An example for the
question itself may realise only one of many possible combinations.
A proof of impossibility rules out all of them.
