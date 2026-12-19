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
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.UniqueSequentialLimits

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

/-- TBE-OP-11424. Does there exist a topological space that does not have cardinality at most
$\mathfrak{c}$, has closed retracts, and is hereditarily Lindelöf? -/
def RankedTriple0683 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
    TopologyByExample.ClosedRetracts X ∧
    HereditarilyLindelofSpace X

/-- TBE-OP-11425. Does there exist a topological space that has finitely generated total
homology, is locally connected, and does not have open path components? -/
def RankedTriple0684 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FinitelyGeneratedHomologySpace X ∧
    LocallyConnectedSpace X ∧
    ¬(TopologyByExample.LocalHomotopy.OpenPathComponents (X))

/-- TBE-OP-11426. Does there exist a topological space that is not k-Lindelöf, is Lindelöf,
and has the Scott topology? -/
def RankedTriple0685 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CoverGames.CountableSubcover .compact X) ∧
    LindelofSpace X ∧
    TopologyByExample.ScottTopologySpace X

/-- TBE-OP-11427. Does there exist a topological space that is not fully T₄, has a KC square,
and is strongly paracompact? -/
def RankedTriple0687 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.FullyT4Space X) ∧
    TopologyByExample.KCSquare X ∧
    TopologyByExample.StronglyParacompactSpace X

/-- TBE-OP-11428. Does there exist a topological space that has vanishing Euler
characteristic, is Menger, and is not strategically Menger? -/
def RankedTriple0688 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.EulerCharacteristicZeroSpace X ∧
    TopologyByExample.CoverGames.Wins .point .fin .sequence X ∧
    ¬(TopologyByExample.CoverGames.Wins .point .fin .history X)

/-- TBE-OP-11429. Does there exist a topological space that is hereditarily separable, is
semi-Hausdorff, and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0695 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    TopologyByExample.SemiHausdorffSpace X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11430. Does there exist a topological space that does not have a basis of compact
open sets, is hereditarily paracompact, and has the Scott topology? -/
def RankedTriple0705 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(PrespectralSpace X) ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    TopologyByExample.ScottTopologySpace X

/-- TBE-OP-11431. Does there exist a topological space that does not have density at most
continuum, is hereditarily Lindelöf, and is well-filtered? -/
def RankedTriple0710 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∧
    HereditarilyLindelofSpace X ∧
    TopologyByExample.WellFilteredSpace X

/-- TBE-OP-11432. Does there exist a topological space that is not k-Rothberger, is Markov
k-Menger, and is metacompact? -/
def RankedTriple0717 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∧
    TopologyByExample.CoverGames.Wins .compact .fin .current X ∧
    TopologyByExample.MetacompactSpace X

/-- TBE-OP-11433. Does there exist a topological space that is not aspherical, has dimension
at most one, and is a $k_3$-space? -/
def RankedTriple0726 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AsphericalSpace X) ∧
    TopologyByExample.DimAtMostOneSpace X ∧
    TopologyByExample.CompactTests.KThree X

/-- TBE-OP-11434. Does there exist a topological space that is arc connected, is
k-Rothberger, and is not Markov k-Menger? -/
def RankedTriple0727 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.CoverGames.Wins .compact .one .sequence X ∧
    ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X)

/-- TBE-OP-11435. Does there exist a topological space that is symmetrizable, is not a
$W$-space, and is weakly locally simply connected? -/
def RankedTriple0728 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.Develop.Symmetrizable X ∧
    ¬(TopologyByExample.WSpace X) ∧
    TopologyByExample.LocalHomotopy.WeakLocalSimple (X)

/-- TBE-OP-11436. Does there exist a topological space that is not aspherical, is strongly
locally homogeneous, and is strongly zero-dimensional? -/
def RankedTriple0730 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AsphericalSpace X) ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X ∧
    TopologyByExample.StronglyZeroDimensionalSpace X

/-- TBE-OP-11437. Does there exist a topological space that has a countable dispersion set,
is a $k_3$-space, and does not have torsion-free homology? -/
def RankedTriple0733 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.CompactTests.KThree X ∧
    ¬(TopologyByExample.TorsionFreeHomologySpace X)

/-- TBE-OP-11438. Does there exist a topological space that has a basis of compact open sets,
has a σ-locally finite $k$-network, and is not a $W$-space? -/
def RankedTriple0734 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    TopologyByExample.SigmaLocallyFiniteKNetwork X ∧
    ¬(TopologyByExample.WSpace X)

/-- TBE-OP-11439. Does there exist a topological space that does not have density at most
continuum, has $G_\delta$ points, and is ω-Menger? -/
def RankedTriple0735 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X

/-- TBE-OP-11440. Does there exist a topological space that is not finite-dimensional, is
locally countable, and is pseudonormal? -/
def RankedTriple0741 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.FiniteDimensionalSpace X) ∧
    TopologyByExample.LocallyCountableSpace X ∧
    TopologyByExample.PseudonormalSpace X

/-- TBE-OP-11441. Does there exist a topological space that is extremally disconnected, does
not have a finite fundamental group, and is sober? -/
def RankedTriple0744 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    TopologyByExample.SoberSpace X

/-- TBE-OP-11442. Does there exist a topological space that is injectively path connected, is
not Markov k-Menger, and is strategically k-Rothberger? -/
def RankedTriple0749 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X) ∧
    TopologyByExample.CoverGames.Wins .compact .one .history X

/-- TBE-OP-11443. Does there exist a topological space that is not Fréchet–Urysohn, has open
homeomorphism orbits, and has a torsion homeomorphism group? -/
def RankedTriple0760 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(FrechetUrysohnSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    TopologyByExample.TorsionHomeomorphismGroup X

/-- TBE-OP-11444. Does there exist a topological space that has a $G_\delta$-diagonal, is not
hereditarily Lindelöf, and is ω-Rothberger? -/
def RankedTriple0765 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGδ (Set.diagonal X) ∧
    ¬(HereditarilyLindelofSpace X) ∧
    TopologyByExample.CoverGames.Wins .omega .one .sequence X

/-- TBE-OP-11445. Does there exist a topological space that is not cozero complemented, is an
F-space, and is nowhere locally compact? -/
def RankedTriple0767 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CozeroComplementedSpace X) ∧
    TopologyByExample.FSpace X ∧
    TopologyByExample.NowhereLocallyCompactSpace X

/-- TBE-OP-11446. Does there exist a topological space that does not have $G_\delta$ points,
is symmetrizable, and has a torsion homeomorphism group? -/
def RankedTriple0768 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (¬(∀ x : X, IsGδ ({x} : Set X))) ∧
    TopologyByExample.Develop.Symmetrizable X ∧
    TopologyByExample.TorsionHomeomorphismGroup X

/-- TBE-OP-11447. Does there exist a topological space that is $LC^1$, is uniquely
homogeneous, and is not a $W$-space? -/
def RankedTriple0775 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocalHomotopy.LCOne (X) ∧
    TopologyByExample.UniquelyHomogeneousSpace X ∧
    ¬(TopologyByExample.WSpace X)

/-- TBE-OP-11448. Does there exist a topological space that has a basis of compact open sets,
has a $G_\delta$-diagonal, and is not totally path disconnected? -/
def RankedTriple0777 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    IsGδ (Set.diagonal X) ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-11449. Does there exist a topological space that has $G_\delta$ points, has no
countable dispersion set, and is ω-Rothberger? -/
def RankedTriple0778 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    TopologyByExample.CoverGames.Wins .omega .one .sequence X

/-- TBE-OP-11450. Does there exist a topological space that is sequential, is not σ-compact,
and is strategically Rothberger? -/
def RankedTriple0783 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SequentialSpace X ∧
    ¬(SigmaCompactSpace X) ∧
    TopologyByExample.CoverGames.Wins .point .one .history X

/-- TBE-OP-11451. Does there exist a topological space that has finitely generated total
homology, is ultranormal, and is not weakly locally contractible? -/
def RankedTriple0784 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FinitelyGeneratedHomologySpace X ∧
    TopologyByExample.UltranormalSpace X ∧
    ¬(TopologyByExample.LocalHomotopy.WeakLocalContractible (X))

/-- TBE-OP-11452. Does there exist a topological space that is countable-dimensional, is
strongly collectionwise normal, and is not weakly infinite-dimensional? -/
def RankedTriple0786 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDimensionalSpace X ∧
    TopologyByExample.StronglyCollectionwiseNormalSpace X ∧
    ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace X)

/-- TBE-OP-11453. Does there exist a topological space that is not a $G_\delta$ space, is
homogeneous, and has a torsion homeomorphism group? -/
def RankedTriple0793 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.GDeltaSpace X) ∧
    TopologyByExample.HomogeneousSpace X ∧
    TopologyByExample.TorsionHomeomorphismGroup X

/-- TBE-OP-11454. Does there exist a topological space that has the Scott topology, has no
σ-locally finite $k$-network, and has a σ-locally finite network? -/
def RankedTriple0795 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ScottTopologySpace X ∧
    ¬(TopologyByExample.SigmaLocallyFiniteKNetwork X) ∧
    TopologyByExample.SigmaLocallyFiniteNetwork X

/-- TBE-OP-11455. Does there exist a topological space that has closed retracts, is not
countable-dimensional, and has dimension at most one? -/
def RankedTriple0799 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ClosedRetracts X ∧
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.DimAtMostOneSpace X

/-- TBE-OP-11456. Does there exist a topological space that is not cozero complemented, is
locally simply connected, and is Menger? -/
def RankedTriple0801 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CozeroComplementedSpace X) ∧
    TopologyByExample.LocalHomotopy.LocalSimple (X) ∧
    TopologyByExample.CoverGames.Wins .point .fin .sequence X

/-- TBE-OP-11457. Does there exist a topological space that does not have a finite
fundamental group, is ω-Rothberger, and is strongly locally homogeneous? -/
def RankedTriple0810 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    TopologyByExample.CoverGames.Wins .omega .one .sequence X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- TBE-OP-11458. Does there exist a topological space that does not have cardinality at most
$2^{\mathfrak{c}}$, has countable spread, and has a countable dispersion set? -/
def RankedTriple0817 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum) ∧
    TopologyByExample.CountableSpread X ∧
    TopologyByExample.HasCountableDispersionSet X

/-- TBE-OP-11459. Does there exist a topological space that has a nonclosed retract, is
core-compact, and is $k_2$-Hausdorff? -/
def RankedTriple0826 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.ClosedRetracts X) ∧
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.CompactTests.KTwoHausdorff X

/-- TBE-OP-11460. Does there exist a topological space that has countable $\pi$-weight, is a
$W$-space, and is not weakly first countable? -/
def RankedTriple0829 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablePiWeight X ∧
    TopologyByExample.WSpace X ∧
    ¬(TopologyByExample.RadialMore.Weak X)

/-- TBE-OP-11461. Does there exist a topological space that is Markov Menger, is normal, and
is not σ-compact? -/
def RankedTriple0834 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .point .fin .current X ∧
    NormalSpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-11462. Does there exist a topological space that is a $k_1$-space, is not
sequential, and is strongly KC? -/
def RankedTriple0838 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactlyCoherentSpace X ∧
    ¬(SequentialSpace X) ∧
    TopologyByExample.StronglyKCSpace X

/-- TBE-OP-11463. Does there exist a topological space that is not collectionwise normal, is
shrinking, and is weakly locally compact? -/
def RankedTriple0844 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CollectionwiseNormalSpace X) ∧
    TopologyByExample.ShrinkingSpace X ∧
    WeaklyLocallyCompactSpace X

/-- TBE-OP-11464. Does there exist a topological space that has an abelian homeomorphism
group, does not have a $G_\delta$-diagonal, and is symmetrizable? -/
def RankedTriple0848 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    ¬(IsGδ (Set.diagonal X)) ∧
    TopologyByExample.Develop.Symmetrizable X

/-- TBE-OP-11465. Does there exist a topological space that has a basis of compact open sets,
is not Fréchet–Urysohn, and is locally arc connected? -/
def RankedTriple0849 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    ¬(FrechetUrysohnSpace X) ∧
    TopologyByExample.LocallyArcConnectedSpace X

/-- TBE-OP-11466. Does there exist a topological space that is completely normal, has
vanishing Euler characteristic, and is not hereditarily collectionwise normal? -/
def RankedTriple0854 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    TopologyByExample.EulerCharacteristicZeroSpace X ∧
    ¬(TopologyByExample.HereditarilyCollectionwiseNormalSpace X)

/-- TBE-OP-11467. Does there exist a topological space that is a cut-point space, is
meta-Lindelöf, and is not a D-space in the sense of van Douwen? -/
def RankedTriple0855 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CutPointSpace X ∧
    TopologyByExample.MetaLindelofSpace X ∧
    ¬(TopologyByExample.VanDouwenDSpace (X))

/-- TBE-OP-11468. Does there exist a topological space that has a basis of compact open sets,
is semi-Hausdorff, and is not strongly Choquet? -/
def RankedTriple0864 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    TopologyByExample.SemiHausdorffSpace X ∧
    ¬(TopologyByExample.StronglyChoquetSpace X)

/-- TBE-OP-11469. Does there exist a topological space that has an abelian homeomorphism
group, has open homeomorphism orbits, and is not sequential? -/
def RankedTriple0869 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    ¬(SequentialSpace X)

/-- TBE-OP-11470. Does there exist a topological space that has $G_\delta$ points, is
k-Rothberger, and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0871 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.Wins .compact .one .sequence X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11471. Does there exist a topological space that is countably paracompact, is
k-Menger, and is not k-Rothberger? -/
def RankedTriple0873 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X ∧
    ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X)

/-- TBE-OP-11472. Does there exist a topological space that does not have $G_\delta$ points,
is semi-Hausdorff, and is weakly first countable? -/
def RankedTriple0876 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (¬(∀ x : X, IsGδ ({x} : Set X))) ∧
    TopologyByExample.SemiHausdorffSpace X ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11473. Does there exist a topological space that is not basically disconnected,
satisfies the countable chain condition, and is an F-space in the zero-set sense? -/
def RankedTriple0877 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∧
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    TopologyByExample.ZeroSetFSpace X

/-- TBE-OP-11474. Does there exist a topological space that is finite-dimensional, is locally
countable, and is not strongly zero-dimensional? -/
def RankedTriple0878 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FiniteDimensionalSpace X ∧
    TopologyByExample.LocallyCountableSpace X ∧
    ¬(TopologyByExample.StronglyZeroDimensionalSpace X)

/-- TBE-OP-11475. Does there exist a topological space that is collectionwise Hausdorff, is
$LC^1$, and is not weakly locally simply connected? -/
def RankedTriple0883 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CollectionwiseHausdorffSpace X ∧
    TopologyByExample.LocalHomotopy.LCOne (X) ∧
    ¬(TopologyByExample.LocalHomotopy.WeakLocalSimple (X))

/-- TBE-OP-11476. Does there exist a topological space that is not aspherical, has a
countable dispersion set, and is locally injectively path connected? -/
def RankedTriple0884 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AsphericalSpace X) ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X

/-- TBE-OP-11477. Does there exist a topological space that has closed retracts, is
extremally disconnected, and is not totally path disconnected? -/
def RankedTriple0887 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ClosedRetracts X ∧
    ExtremallyDisconnected X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-11478. Does there exist a topological space that is countable-dimensional, is not
R₀, and is strongly locally homogeneous? -/
def RankedTriple0891 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDimensionalSpace X ∧
    ¬(R0Space X) ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- TBE-OP-11479. Does there exist a topological space that is not locally connected, has
open homeomorphism orbits, and is semilocally contractible? -/
def RankedTriple0892 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(LocallyConnectedSpace X) ∧
    TopologyByExample.OpenOrbitsSpace X ∧
    TopologyByExample.LocalHomotopy.SemiContractible (X)

/-- TBE-OP-11480. Does there exist a topological space that has a countable dispersion set,
is locally arc connected, and does not have a torsion-free fundamental group? -/
def RankedTriple0900 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.TorsionFreeFundamentalGroupSpace X)

/-- TBE-OP-11481. Does there exist a topological space that is a $k_3$-space, is Rothberger,
and does not have trivial first homology? -/
def RankedTriple0902 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CompactTests.KThree X ∧
    TopologyByExample.CoverGames.Wins .point .one .sequence X ∧
    ¬(TopologyByExample.TrivialFirstHomologySpace X)

/-- TBE-OP-11482. Does there exist a topological space that is semilocally contractible, is
shrinking, and is not strongly collectionwise normal? -/
def RankedTriple0915 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocalHomotopy.SemiContractible (X) ∧
    TopologyByExample.ShrinkingSpace X ∧
    ¬(TopologyByExample.StronglyCollectionwiseNormalSpace X)

/-- TBE-OP-11483. Does there exist a topological space that has $G_\delta$ points, is
hereditarily paracompact, and is not subparacompact? -/
def RankedTriple0918 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.HereditarilyParacompactSpace X ∧
    ¬(TopologyByExample.SubparacompactSpace X)

/-- TBE-OP-11484. Does there exist a topological space that is locally Hausdorff, is not
punctiform, and is strategically Rothberger? -/
def RankedTriple0928 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyHausdorffSpace X ∧
    ¬(TopologyByExample.PunctiformSpace X) ∧
    TopologyByExample.CoverGames.Wins .point .one .history X

/-- TBE-OP-11485. Does there exist a topological space that is arc connected, has closed
retracts, and is not coherent? -/
def RankedTriple0936 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ArcConnectedSpace X ∧
    TopologyByExample.ClosedRetracts X ∧
    ¬(TopologyByExample.CoherentSpace X)

/-- TBE-OP-11486. Does there exist a topological space that is hereditarily collectionwise
normal, is not subparacompact, and is a D-space in the sense of van Douwen? -/
def RankedTriple0940 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyCollectionwiseNormalSpace X ∧
    ¬(TopologyByExample.SubparacompactSpace X) ∧
    TopologyByExample.VanDouwenDSpace (X)

/-- TBE-OP-11487. Does there exist a topological space that is not KC, has a torsion
homeomorphism group, and is weak Hausdorff? -/
def RankedTriple0941 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.KCSpace X) ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    TopologyByExample.WeakHausdorffSpace X

/-- TBE-OP-11488. Does there exist a topological space that is not $\alpha_{1}$, has
countable $\pi$-character, and is strongly locally homogeneous? -/
def RankedTriple0943 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Alpha.Space .one X) ∧
    TopologyByExample.CountablePiCharacter X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- TBE-OP-11489. Does there exist a topological space that has countable spread, is KC, and
is not strongly KC? -/
def RankedTriple0954 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableSpread X ∧
    TopologyByExample.KCSpace X ∧
    ¬(TopologyByExample.StronglyKCSpace X)

/-- TBE-OP-11490. Does there exist a topological space that is not $\alpha_{3}$, is a
$k_3$-space, and is weakly first countable? -/
def RankedTriple0955 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Alpha.Space .three X) ∧
    TopologyByExample.CompactTests.KThree X ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11491. Does there exist a topological space that has an abelian homeomorphism
group, is $k_2$-Hausdorff, and is not well-filtered? -/
def RankedTriple0963 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.AbelianHomeomorphismGroup X ∧
    TopologyByExample.CompactTests.KTwoHausdorff X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-11492. Does there exist a topological space that is not locally contractible, is
locally path connected, and is uniquely homogeneous? -/
def RankedTriple0964 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) ∧
    LocallyPathConnectedSpace X ∧
    TopologyByExample.UniquelyHomogeneousSpace X

/-- TBE-OP-11493. Does there exist a topological space that has a basis of compact open sets,
is not locally relatively compact, and has unique sequential limits? -/
def RankedTriple0970 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-11494. Does there exist a topological space that is locally arc connected, is not
semilocally contractible, and is strongly zero-dimensional? -/
def RankedTriple0974 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyArcConnectedSpace X ∧
    ¬(TopologyByExample.LocalHomotopy.SemiContractible (X)) ∧
    TopologyByExample.StronglyZeroDimensionalSpace X

/-- TBE-OP-11495. Does there exist a topological space that is not $\alpha_{1.5}$, is
basically disconnected, and is strongly locally homogeneous? -/
def RankedTriple0975 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Alpha.Space .half X) ∧
    TopologyByExample.BasicallyDisconnectedSpace X ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- TBE-OP-11496. Does there exist a topological space that is not collectionwise Hausdorff,
is finite-dimensional, and is uniquely homogeneous? -/
def RankedTriple0990 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CollectionwiseHausdorffSpace X) ∧
    TopologyByExample.FiniteDimensionalSpace X ∧
    TopologyByExample.UniquelyHomogeneousSpace X

/-- TBE-OP-11497. Does there exist a topological space that is normal, is ω-bounded, and is
not shrinking? -/
def RankedTriple0991 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧
    (∀ s : Set X, s.Countable → IsCompact (closure s)) ∧
    ¬(TopologyByExample.ShrinkingSpace X)

/-- TBE-OP-11498. Does there exist a topological space that is core-compact, is a
$k_3$-space, and is not locally compact? -/
def RankedTriple0995 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.CompactTests.KThree X ∧
    ¬(LocallyCompactSpace X)

/-- TBE-OP-11499. Does there exist a topological space that is not basically disconnected, is
an F-space, and is Rothberger? -/
def RankedTriple0997 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.BasicallyDisconnectedSpace X) ∧
    TopologyByExample.FSpace X ∧
    TopologyByExample.CoverGames.Wins .point .one .sequence X

/-- TBE-OP-11500. Does there exist a topological space that has dimension at most one, has
$G_\delta$ points, and does not have torsion-free homology? -/
def RankedTriple0998 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.DimAtMostOneSpace X ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    ¬(TopologyByExample.TorsionFreeHomologySpace X)

end TopologyByExample.OpenProblems.FrontierMined
