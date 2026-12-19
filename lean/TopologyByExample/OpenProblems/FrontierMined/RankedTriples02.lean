/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Existence questions on three properties

The numbers in the declaration names are ranks in `notes/triple-priorities/triples.csv`.
All three conditions refer to the same space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-11347. Does there exist a topological space that is not countable-dimensional, has
dimension at most one, and is semi-Hausdorff? -/
def RankedTriple0417 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.DimAtMostOneSpace X ∧
    TopologyByExample.SemiHausdorffSpace X

/-- TBE-OP-11348. Does there exist a topological space that is meta-Lindelöf, is shrinking,
and is not subparacompact? -/
def RankedTriple0420 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.MetaLindelofSpace X ∧
    TopologyByExample.ShrinkingSpace X ∧
    ¬(TopologyByExample.SubparacompactSpace X)

/-- TBE-OP-11349. Does there exist a topological space that does not have cardinality less
than $2^{\mathfrak c}$, has $G_\delta$ points, and is Menger? -/
def RankedTriple0422 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.Wins .point .fin .sequence X

/-- TBE-OP-11350. Does there exist a topological space that is arc connected, is
core-compact, and is not locally compact? -/
def RankedTriple0426 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.CoreCompactSpace X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-11351. Does there exist a topological space that is homogeneous, has a torsion
homeomorphism group, and does not have trivial first homology? -/
def RankedTriple0428 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.TrivialFirstHomologySpace X)

/-- TBE-OP-11352. Does there exist a topological space that does not have countable
tightness, is a $G_\delta$ space, and is a $k_1$-space? -/
def RankedTriple0431 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountablyTightSpace X) ∧
    TopologyByExample.GDeltaSpace X ∧
    CompactlyCoherentSpace X

/-- TBE-OP-11353. Does there exist a topological space that has a $G_\delta$-diagonal, is
paracompact, and is not subparacompact? -/
def RankedTriple0456 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGδ (Set.diagonal X) ∧
    ParacompactSpace X ∧
    ¬(TopologyByExample.SubparacompactSpace X)

/-- TBE-OP-11354. Does there exist a topological space that is locally countable, is not
ultranormal, and is weakly infinite-dimensional? -/
def RankedTriple0460 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyCountableSpace X ∧
    ¬(TopologyByExample.UltranormalSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- TBE-OP-11355. Does there exist a topological space that does not have countable spread,
has a $G_\delta$-diagonal, and is Menger? -/
def RankedTriple0469 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountableSpread X) ∧
    IsGδ (Set.diagonal X) ∧
    TopologyByExample.CoverGames.Wins .point .fin .sequence X

/-- TBE-OP-11356. Does there exist a topological space that is not R₁, is semiregular, and is
strongly locally homogeneous? -/
def RankedTriple0472 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(R1Space X) ∧
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- TBE-OP-11357. Does there exist a topological space that is not $\alpha_{2}$, is
semiregular, and is weakly first countable? -/
def RankedTriple0473 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Alpha.Space .two X) ∧
    TopologyByExample.SemiregularSpace X ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11358. Does there exist a topological space that has countable spread, does not
have density at most continuum, and is semiregular? -/
def RankedTriple0477 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableSpread X ∧
    ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∧
    TopologyByExample.SemiregularSpace X

/-- TBE-OP-11359. Does there exist a topological space that has closed retracts, has a
countable dispersion set, and does not have a torsion-free fundamental group? -/
def RankedTriple0478 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ClosedRetracts X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-11360. Does there exist a topological space that has countable spread, is not
hereditarily Lindelöf, and is locally arc connected? -/
def RankedTriple0484 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableSpread X ∧
    ¬(HereditarilyLindelofSpace X) ∧
    TopologyByExample.LocallyArcConnectedSpace X

/-- TBE-OP-11361. Does there exist a topological space that has open homeomorphism orbits,
has a torsion homeomorphism group, and is not weakly first countable? -/
def RankedTriple0491 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.OpenOrbitsSpace X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.RadialMore.Weak X)

/-- TBE-OP-11362. Does there exist a topological space that is not aspherical, has a
countable dispersion set, and is injectively path connected? -/
def RankedTriple0496 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AsphericalSpace X) ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.InjectivelyPathConnectedSpace X

/-- TBE-OP-11363. Does there exist a topological space that does not have cardinality at most
$2^{\mathfrak{c}}$, has $G_\delta$ points, and is ω-Lindelöf? -/
def RankedTriple0498 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.CountableSubcover .omega X

/-- TBE-OP-11364. Does there exist a topological space that does not have countable extent,
is weakly infinite-dimensional, and is weakly Lindelöf? -/
def RankedTriple0501 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X ∧
    TopologyByExample.WeaklyLindelofSpace X

/-- TBE-OP-11365. Does there exist a topological space that is completely normal, is not
hereditarily collectionwise normal, and is path connected? -/
def RankedTriple0511 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X) ∧
    TopologyByExample.PathPreconnectedSpace X

/-- TBE-OP-11366. Does there exist a topological space that is not coherent, has $G_\delta$
points, and has unique sequential limits? -/
def RankedTriple0514 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CoherentSpace X) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-11367. Does there exist a topological space that has countable tightness, is not
σ-relatively compact, and is strategically Rothberger? -/
def RankedTriple0524 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyTightSpace X ∧
    ¬(TopologyByExample.CoverGames.SigmaRelative X) ∧
    TopologyByExample.CoverGames.Wins .point .one .history X

/-- TBE-OP-11368. Does there exist a topological space that is not locally Hausdorff, is
sober, and is strongly locally homogeneous? -/
def RankedTriple0526 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.LocallyHausdorffSpace X) ∧
    TopologyByExample.SoberSpace X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- TBE-OP-11369. Does there exist a topological space that is finite-dimensional, is not
σ-compact, and is σ-relatively compact? -/
def RankedTriple0527 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FiniteDimensionalSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    TopologyByExample.CoverGames.SigmaRelative X

/-- TBE-OP-11370. Does there exist a topological space that is not locally contractible, is a
P-space, and is separable? -/
def RankedTriple0529 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) ∧
    TopologyByExample.PSpace X ∧
    TopologicalSpace.SeparableSpace X

/-- TBE-OP-11371. Does there exist a topological space that has closed retracts, is not
countably metacompact, and is strategically Rothberger? -/
def RankedTriple0533 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ClosedRetracts X ∧
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    TopologyByExample.CoverGames.Wins .point .one .history X

/-- TBE-OP-11372. Does there exist a topological space that is not paracompact, is strongly
collectionwise normal, and is a D-space in the sense of van Douwen? -/
def RankedTriple0536 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(ParacompactSpace X) ∧
    TopologyByExample.StronglyCollectionwiseNormalSpace X ∧
    TopologyByExample.VanDouwenDSpace (X)

/-- TBE-OP-11373. Does there exist a topological space that is countable dense homogeneous,
has countable $\pi$-weight, and is not Hausdorff? -/
def RankedTriple0537 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDenseHomogeneousSpace X ∧
    TopologyByExample.CountablePiWeight X ∧
    ¬(T2Space X)

/-- TBE-OP-11374. Does there exist a topological space that has a basis of compact open sets,
does not have dimension at most one, and is weakly infinite-dimensional? -/
def RankedTriple0538 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    ¬(TopologyByExample.DimAtMostOneSpace X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- TBE-OP-11375. Does there exist a topological space that is 2-Markov Menger, is a
$k_1$-space, and is not σ-relatively compact? -/
def RankedTriple0540 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .point .fin .two X ∧
    CompactlyCoherentSpace X ∧
    ¬(TopologyByExample.CoverGames.SigmaRelative X)

/-- TBE-OP-11376. Does there exist a topological space that is a $k_3$-space, is
strategically Rothberger, and is not totally path disconnected? -/
def RankedTriple0541 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CompactTests.KThree X ∧
    TopologyByExample.CoverGames.Wins .point .one .history X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-11377. Does there exist a topological space that is locally arc connected, is
locally compact, and is not strongly Choquet? -/
def RankedTriple0552 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.StronglyChoquetSpace X)

/-- TBE-OP-11378. Does there exist a topological space that is an F-space, is not
pseudocompact, and is σ-connected? -/
def RankedTriple0554 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FSpace X ∧
    ¬(TopologyByExample.PseudocompactSpace X) ∧
    TopologyByExample.RadialMore.SigmaConnected X

/-- TBE-OP-11379. Does there exist a topological space that is Markov Menger, is semiregular,
and is not σ-compact? -/
def RankedTriple0555 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .point .fin .current X ∧
    TopologyByExample.SemiregularSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-11380. Does there exist a topological space that is locally relatively compact, is
not paracompact, and has the Scott topology? -/
def RankedTriple0556 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyRelativelyCompactSpace X ∧
    ¬(ParacompactSpace X) ∧
    TopologyByExample.ScottTopologySpace X

/-- TBE-OP-11381. Does there exist a topological space that does not have cardinality at most
$\mathfrak{c}$, is symmetrizable, and has weight at most $\mathfrak{c}$? -/
def RankedTriple0557 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
    TopologyByExample.Develop.Symmetrizable X ∧
    TopologyByExample.WeightAtMostContinuum X

/-- TBE-OP-11382. Does there exist a topological space that does not have cardinality at most
$2^{\mathfrak{c}}$, has closed retracts, and is separable? -/
def RankedTriple0562 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    TopologyByExample.ClosedRetracts X ∧
    TopologicalSpace.SeparableSpace X

/-- TBE-OP-11383. Does there exist a topological space that is $LC^1$, is Lindelöf, and is
not ω-Lindelöf? -/
def RankedTriple0565 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocalHomotopy.LCOne (X) ∧
    LindelofSpace X ∧
    ¬(TopologyByExample.CoverGames.CountableSubcover .omega X)

/-- TBE-OP-11384. Does there exist a topological space that is locally compact, has a
σ-locally finite $k$-network, and is not weakly first countable? -/
def RankedTriple0569 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteKNetwork X ∧
    ¬(TopologyByExample.RadialMore.Weak X)

/-- TBE-OP-11385. Does there exist a topological space that is not a $k_{\omega,1}$-space, is
strategically k-Rothberger, and is weakly first countable? -/
def RankedTriple0570 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CompactTests.KOmega false X) ∧
    TopologyByExample.CoverGames.Wins .compact .one .history X ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11386. Does there exist a topological space that has countable extent, is not
hereditarily separable, and is symmetrizable? -/
def RankedTriple0571 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) ∧
    ¬(TopologyByExample.HereditarilySeparableSpace X) ∧
    TopologyByExample.Develop.Symmetrizable X

/-- TBE-OP-11387. Does there exist a topological space that is finite-dimensional, has a KC
square, and is not Hausdorff? -/
def RankedTriple0583 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FiniteDimensionalSpace X ∧
    TopologyByExample.KCSquare X ∧
    ¬(T2Space X)

/-- TBE-OP-11388. Does there exist a topological space that has an abelian homeomorphism
group, has open homeomorphism orbits, and is not radial? -/
def RankedTriple0586 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    ¬(TopologyByExample.RadialSpace X)

/-- TBE-OP-11389. Does there exist a topological space that has a basis of compact open sets,
is not countable-dimensional, and is semiregular? -/
def RankedTriple0587 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.SemiregularSpace X

/-- TBE-OP-11390. Does there exist a topological space that has $G_\delta$ points, is
strategically k-Menger, and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0590 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.Wins .compact .fin .history X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11391. Does there exist a topological space that is bihomogeneous, does not have a
finite fundamental group, and has a torsion homeomorphism group? -/
def RankedTriple0591 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.BihomogeneousSpace X ∧
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X

/-- TBE-OP-11392. Does there exist a topological space that is core-compact, is not a
$k_3$-space, and is weak Hausdorff? -/
def RankedTriple0595 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    ¬(TopologyByExample.CompactTests.KThree X) ∧
    TopologyByExample.WeakHausdorffSpace X

/-- TBE-OP-11393. Does there exist a topological space that is a Baire space, is not R₀, and
is strongly locally homogeneous? -/
def RankedTriple0599 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    BaireSpace X ∧
    ¬(R0Space X) ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- TBE-OP-11394. Does there exist a topological space that is core-compact, does not have
countable extent, and is injectively path connected? -/
def RankedTriple0600 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧
    TopologyByExample.InjectivelyPathConnectedSpace X

/-- TBE-OP-11395. Does there exist a topological space that is homogeneous, is not
quasi-sober, and is semiregular? -/
def RankedTriple0602 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HomogeneousSpace X ∧
    ¬(QuasiSober X) ∧
    TopologyByExample.SemiregularSpace X

/-- TBE-OP-11396. Does there exist a topological space that is not hemicompact, is locally
injectively path connected, and is strategically k-Rothberger? -/
def RankedTriple0610 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CompactTests.Hemicompact X) ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.CoverGames.Wins .compact .one .history X

/-- TBE-OP-11397. Does there exist a topological space that does not satisfy the countable
chain condition, is symmetrizable, and is weakly Lindelöf? -/
def RankedTriple0611 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    TopologyByExample.Develop.Symmetrizable X ∧
    TopologyByExample.WeaklyLindelofSpace X

/-- TBE-OP-11398. Does there exist a topological space that is aspherical, has dimension at
most one, and does not have a torsion-free fundamental group? -/
def RankedTriple0616 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AsphericalSpace X ∧
    TopologyByExample.DimAtMostOneSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-11399. Does there exist a topological space that has the fixed-point property,
admits an H-space structure, and does not have trivial first homology? -/
def RankedTriple0617 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.AdmitsHSpaceStructure X ∧
    ¬(TopologyByExample.TrivialFirstHomologySpace X)

/-- TBE-OP-11400. Does there exist a topological space that is not countably metacompact, is
a D-space in the sense of van Douwen, and is weakly infinite-dimensional? -/
def RankedTriple0618 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountablyMetacompactSpace X) ∧
    TopologyByExample.VanDouwenDSpace (X) ∧
    TopologyByExample.WeaklyInfiniteDimensionalSpace X

/-- TBE-OP-11401. Does there exist a topological space that is not semilocally simply
connected, has a torsion-free fundamental group, and has trivial first homology? -/
def RankedTriple0620 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.LocalHomotopy.SemiSimple (X)) ∧
    TopologyByExample.TorsionFreeFundamentalGroupSpace X ∧
    TopologyByExample.TrivialFirstHomologySpace X

/-- TBE-OP-11402. Does there exist a topological space that is $LC^1$, is shrinking, and is
not strongly collectionwise normal? -/
def RankedTriple0623 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocalHomotopy.LCOne (X) ∧
    TopologyByExample.ShrinkingSpace X ∧
    ¬(TopologyByExample.StronglyCollectionwiseNormalSpace X)

/-- TBE-OP-11403. Does there exist a topological space that is arc connected, does not have
countable $\pi$-character, and is weakly first countable? -/
def RankedTriple0628 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    ¬(TopologyByExample.CountablePiCharacter X) ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11404. Does there exist a topological space that admits an H-space structure, is
strongly connected, and does not have a torsion-free fundamental group? -/
def RankedTriple0629 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AdmitsHSpaceStructure X ∧
    TopologyByExample.StronglyConnectedSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-11405. Does there exist a topological space that is extremally disconnected, is
pseudocompact, and is not weakly Lindelöf? -/
def RankedTriple0631 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    TopologyByExample.PseudocompactSpace X ∧
    ¬(TopologyByExample.WeaklyLindelofSpace X)

/-- TBE-OP-11406. Does there exist a topological space that has a $G_\delta$-diagonal, is
ω-Menger, and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0632 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGδ (Set.diagonal X) ∧
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11407. Does there exist a topological space that is extremally disconnected, is
quasi-sober, and does not have trivial first homology? -/
def RankedTriple0635 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    QuasiSober X ∧
    ¬(TopologyByExample.TrivialFirstHomologySpace X)

/-- TBE-OP-11408. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, does not have a finite fundamental group, and is R₀? -/
def RankedTriple0639 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    R0Space X

/-- TBE-OP-11409. Does there exist a topological space that is hereditarily Lindelöf, is not
ω-Lindelöf, and is semilocally contractible? -/
def RankedTriple0640 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    ¬(TopologyByExample.CoverGames.CountableSubcover .omega X) ∧
    TopologyByExample.LocalHomotopy.SemiContractible (X)

/-- TBE-OP-11410. Does there exist a topological space that is not completely regular, is
strongly locally homogeneous, and has a torsion homeomorphism group? -/
def RankedTriple0650 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(CompletelyRegularSpace X) ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
    TopologyByExample.TorsionHomeomorphismGroup X

/-- TBE-OP-11411. Does there exist a topological space that is arc connected, has a countable
dispersion set, and is not subparacompact? -/
def RankedTriple0654 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    ¬(TopologyByExample.SubparacompactSpace X)

/-- TBE-OP-11412. Does there exist a topological space that is $k_2$-Hausdorff, is not a
$k_3$-space, and is locally compact? -/
def RankedTriple0657 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CompactTests.KTwoHausdorff X ∧
    ¬(TopologyByExample.CompactTests.KThree X) ∧
    LocallyCompactSpace X

/-- TBE-OP-11413. Does there exist a topological space that is core-compact, does not have
countable $\pi$-character, and has a σ-locally finite $k$-network? -/
def RankedTriple0660 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    ¬(TopologyByExample.CountablePiCharacter X) ∧
    TopologyByExample.SigmaLocallyFiniteKNetwork X

/-- TBE-OP-11414. Does there exist a topological space that is not countable-dimensional, is
locally Hausdorff, and is Rothberger? -/
def RankedTriple0662 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.LocallyHausdorffSpace X ∧
    TopologyByExample.CoverGames.Wins .point .one .sequence X

/-- TBE-OP-11415. Does there exist a topological space that is core-compact, is
semi-Hausdorff, and is not weakly locally compact? -/
def RankedTriple0664 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.SemiHausdorffSpace X ∧
    ¬(WeaklyLocallyCompactSpace X)

/-- TBE-OP-11416. Does there exist a topological space that has a $G_\delta$-diagonal, is
k-Rothberger, and is not metacompact? -/
def RankedTriple0665 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGδ (Set.diagonal X) ∧
    TopologyByExample.CoverGames.Wins .compact .one .sequence X ∧
    ¬(TopologyByExample.MetacompactSpace X)

/-- TBE-OP-11417. Does there exist a topological space that has a nonclosed retract, is
finite-dimensional, and is KC? -/
def RankedTriple0666 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.ClosedRetracts X) ∧
    TopologyByExample.FiniteDimensionalSpace X ∧
    TopologyByExample.KCSpace X

/-- TBE-OP-11418. Does there exist a topological space that has a basis of compact open sets,
does not have a finite fundamental group, and is normal? -/
def RankedTriple0668 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    NormalSpace X

/-- TBE-OP-11419. Does there exist a topological space that is not $\alpha_{1}$, is locally
arc connected, and is weakly first countable? -/
def RankedTriple0669 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Alpha.Space .one X) ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11420. Does there exist a topological space that is not basically disconnected,
has countable spread, and is an F-space? -/
def RankedTriple0674 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∧
    TopologyByExample.CountableSpread X ∧
    TopologyByExample.FSpace X

/-- TBE-OP-11421. Does there exist a topological space that is not basically disconnected,
has finitely generated total homology, and is locally countable? -/
def RankedTriple0680 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∧
    TopologyByExample.FinitelyGeneratedHomologySpace X ∧
    TopologyByExample.LocallyCountableSpace X

/-- TBE-OP-11422. Does there exist a topological space that has closed retracts, is
rationally acyclic, and does not have unique sequential limits? -/
def RankedTriple0681 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ClosedRetracts X ∧
    TopologyByExample.RationallyAcyclicSpace X ∧
    ¬(TopologyByExample.UniqueSequentialLimitsSpace X)

/-- TBE-OP-11423. Does there exist a topological space that is not connected, has vanishing
Euler characteristic, and is extremally disconnected? -/
def RankedTriple0682 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(PreconnectedSpace X) ∧
    TopologyByExample.EulerCharacteristicZeroSpace X ∧
    ExtremallyDisconnected X

end TopologyByExample.OpenProblems.FrontierMined
