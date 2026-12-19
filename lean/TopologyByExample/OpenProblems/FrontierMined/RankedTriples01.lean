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
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Networks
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

/-- TBE-OP-11270. Does there exist a topological space that does not have cardinality less
than $2^{\mathfrak c}$, has $G_\delta$ points, and is k-Lindelöf? -/
def RankedTriple0009 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.CountableSubcover .compact X

/-- TBE-OP-11271. Does there exist a topological space that is not hemicompact, is ω-Menger,
and has the Scott topology? -/
def RankedTriple0030 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CompactTests.Hemicompact X) ∧
    TopologyByExample.CoverGames.Wins .omega .fin .sequence X ∧
    TopologyByExample.ScottTopologySpace X

/-- TBE-OP-11272. Does there exist a topological space that is ω-Lindelöf, is T₁, and is not
a D-space in the sense of van Douwen? -/
def RankedTriple0046 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.CountableSubcover .omega X ∧
    T1Space X ∧
    ¬(TopologyByExample.VanDouwenDSpace (X))

/-- TBE-OP-11273. Does there exist a topological space that is core-compact, is k-Menger, and
is not Markov k-Menger? -/
def RankedTriple0051 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X ∧
    ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X)

/-- TBE-OP-11274. Does there exist a topological space that is k-Menger, is not k-Rothberger,
and is a $k_1$-space? -/
def RankedTriple0061 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X ∧
    ¬(TopologyByExample.CoverGames.Wins .compact .one .sequence X) ∧
    CompactlyCoherentSpace X

/-- TBE-OP-11275. Does there exist a topological space that is completely normal, is not
completely regular, and is nowhere locally compact? -/
def RankedTriple0070 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompletelyNormalSpace X ∧
    ¬(CompletelyRegularSpace X) ∧
    TopologyByExample.NowhereLocallyCompactSpace X

/-- TBE-OP-11276. Does there exist a topological space that is countably paracompact, has a
σ-locally finite network, and is not submetacompact? -/
def RankedTriple0078 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteNetwork X ∧
    ¬(TopologyByExample.SubmetacompactSpace X)

/-- TBE-OP-11277. Does there exist a topological space that is a $k_1$-space, is
strategically k-Menger, and is not strategically k-Rothberger? -/
def RankedTriple0079 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactlyCoherentSpace X ∧
    TopologyByExample.CoverGames.Wins .compact .fin .history X ∧
    ¬(TopologyByExample.CoverGames.Wins .compact .one .history X)

/-- TBE-OP-11278. Does there exist a topological space that is not countable-dimensional, is
finite-dimensional, and has a $G_\delta$-diagonal? -/
def RankedTriple0082 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.FiniteDimensionalSpace X ∧
    IsGδ (Set.diagonal X)

/-- TBE-OP-11279. Does there exist a topological space that is compactly generated, is not
sequential, and has a σ-locally finite network? -/
def RankedTriple0087 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactlyGeneratedSpace X ∧
    ¬(SequentialSpace X) ∧
    TopologyByExample.SigmaLocallyFiniteNetwork X

/-- TBE-OP-11280. Does there exist a topological space that is not Markov k-Menger, is
Menger, and has the Scott topology? -/
def RankedTriple0088 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CoverGames.Wins .compact .fin .current X) ∧
    TopologyByExample.CoverGames.Wins .point .fin .sequence X ∧
    TopologyByExample.ScottTopologySpace X

/-- TBE-OP-11281. Does there exist a topological space that is not limit point compact, is
pseudonormal, and is strongly connected? -/
def RankedTriple0092 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (¬(∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s))) ∧
    TopologyByExample.PseudonormalSpace X ∧
    TopologyByExample.StronglyConnectedSpace X

/-- TBE-OP-11282. Does there exist a topological space that is core-compact, is not strongly
Choquet, and has unique sequential limits? -/
def RankedTriple0094 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    ¬(TopologyByExample.StronglyChoquetSpace X) ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-11283. Does there exist a topological space that is countably paracompact, is
para-Lindelöf, and is not paracompact? -/
def RankedTriple0096 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyParacompactSpace X ∧
    TopologyByExample.ParaLindelofSpace X ∧
    ¬(ParacompactSpace X)

/-- TBE-OP-11284. Does there exist a topological space that is hereditarily Lindelöf, is
compactly generated, and is not pseudoradial? -/
def RankedTriple0103 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    HereditarilyLindelofSpace X ∧
    CompactlyGeneratedSpace X ∧
    ¬(TopologyByExample.RadialMore.Pseudo X)

/-- TBE-OP-11285. Does there exist a topological space that has a nonclosed retract, is
locally arc connected, and is an F-space in the zero-set sense? -/
def RankedTriple0108 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.ClosedRetracts X) ∧
    TopologyByExample.LocallyArcConnectedSpace X ∧
    TopologyByExample.ZeroSetFSpace X

/-- TBE-OP-11286. Does there exist a topological space that is hereditarily separable, is not
σ-relatively compact, and is strategically Menger? -/
def RankedTriple0120 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilySeparableSpace X ∧
    ¬(TopologyByExample.CoverGames.SigmaRelative X) ∧
    TopologyByExample.CoverGames.Wins .point .fin .history X

/-- TBE-OP-11287. Does there exist a topological space that is not $\alpha_{1}$, is
injectively path connected, and is weakly first countable? -/
def RankedTriple0136 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Alpha.Space .one X) ∧
    TopologyByExample.InjectivelyPathConnectedSpace X ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11288. Does there exist a topological space that does not have countable extent,
is pseudocompact, and is pseudonormal? -/
def RankedTriple0138 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧
    TopologyByExample.PseudocompactSpace X ∧
    TopologyByExample.PseudonormalSpace X

/-- TBE-OP-11289. Does there exist a topological space that does not have cardinality at most
$\mathfrak{c}$, has $G_\delta$ points, and is k-Menger? -/
def RankedTriple0144 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X

/-- TBE-OP-11290. Does there exist a topological space that is not a $k_{\omega,1}$-space, is
Rothberger, and has the Scott topology? -/
def RankedTriple0146 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CompactTests.KOmega false X) ∧
    TopologyByExample.CoverGames.Wins .point .one .sequence X ∧
    TopologyByExample.ScottTopologySpace X

/-- TBE-OP-11291. Does there exist a topological space that is 2-Markov Menger, has
$G_\delta$ points, and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0147 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .point .fin .two X ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11292. Does there exist a topological space that is not locally relatively
compact, is paracompact, and has the Scott topology? -/
def RankedTriple0156 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X) ∧
    ParacompactSpace X ∧
    TopologyByExample.ScottTopologySpace X

/-- TBE-OP-11293. Does there exist a topological space that has a $G_\delta$-diagonal, has no
countable dispersion set, and is Rothberger? -/
def RankedTriple0160 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGδ (Set.diagonal X) ∧
    ¬(TopologyByExample.HasCountableDispersionSet X) ∧
    TopologyByExample.CoverGames.Wins .point .one .sequence X

/-- TBE-OP-11294. Does there exist a topological space that is not Markov Rothberger, is
ω-Rothberger, and has the Scott topology? -/
def RankedTriple0162 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CoverGames.Wins .point .one .current X) ∧
    TopologyByExample.CoverGames.Wins .omega .one .sequence X ∧
    TopologyByExample.ScottTopologySpace X

/-- TBE-OP-11295. Does there exist a topological space that does not have cardinality less
than $2^{\mathfrak c}$, has a countable dispersion set, and is hereditarily Lindelöf? -/
def RankedTriple0165 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X < 2 ^ Cardinal.continuum) ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    HereditarilyLindelofSpace X

/-- TBE-OP-11296. Does there exist a topological space that is collectionwise normal, is not
shrinking, and is a D-space in the sense of van Douwen? -/
def RankedTriple0167 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CollectionwiseNormalSpace X ∧
    ¬(TopologyByExample.ShrinkingSpace X) ∧
    TopologyByExample.VanDouwenDSpace (X)

/-- TBE-OP-11297. Does there exist a topological space that is countably metacompact, is not
metacompact, and is para-Lindelöf? -/
def RankedTriple0168 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyMetacompactSpace X ∧
    ¬(TopologyByExample.MetacompactSpace X) ∧
    TopologyByExample.ParaLindelofSpace X

/-- TBE-OP-11298. Does there exist a topological space that is core-compact, is not
hemicompact, and is k-Rothberger? -/
def RankedTriple0178 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    ¬(TopologyByExample.CompactTests.Hemicompact X) ∧
    TopologyByExample.CoverGames.Wins .compact .one .sequence X

/-- TBE-OP-11299. Does there exist a topological space that is not $\alpha_{1.5}$, is locally
injectively path connected, and is weakly first countable? -/
def RankedTriple0181 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Alpha.Space .half X) ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11300. Does there exist a topological space that does not have a finite
fundamental group, has the fixed-point property, and admits an H-space structure? -/
def RankedTriple0182 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.FiniteFundamentalGroupSpace X) ∧
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.AdmitsHSpaceStructure X

/-- TBE-OP-11301. Does there exist a topological space that has closed retracts, does not
have $G_\delta$ points, and is weakly first countable? -/
def RankedTriple0184 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ClosedRetracts X ∧
    (¬(∀ x : X, IsGδ ({x} : Set X))) ∧
    TopologyByExample.RadialMore.Weak X

/-- TBE-OP-11302. Does there exist a topological space that is core-compact, is
$k_2$-Hausdorff, and is not locally relatively compact? -/
def RankedTriple0187 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.CompactTests.KTwoHausdorff X ∧
    ¬(TopologyByExample.LocallyRelativelyCompactSpace X)

/-- TBE-OP-11303. Does there exist a topological space that is k-Rothberger, is not
σ-compact, and is σ-relatively compact? -/
def RankedTriple0190 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .compact .one .sequence X ∧
    ¬(SigmaCompactSpace X) ∧
    TopologyByExample.CoverGames.SigmaRelative X

/-- TBE-OP-11304. Does there exist a topological space that is a $k_1$-space, is not Markov
Menger, and is strategically Rothberger? -/
def RankedTriple0192 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactlyCoherentSpace X ∧
    ¬(TopologyByExample.CoverGames.Wins .point .fin .current X) ∧
    TopologyByExample.CoverGames.Wins .point .one .history X

/-- TBE-OP-11305. Does there exist a topological space that is not aspherical, has a
countable dispersion set, and is semi-Hausdorff? -/
def RankedTriple0193 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AsphericalSpace X) ∧
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.SemiHausdorffSpace X

/-- TBE-OP-11306. Does there exist a topological space that is a $G_\delta$ space, is
ω-Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0200 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.GDeltaSpace X ∧
    TopologyByExample.CoverGames.CountableSubcover .omega X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11307. Does there exist a topological space that has closed retracts, is not a
$k_3$-space, and is locally compact? -/
def RankedTriple0201 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ClosedRetracts X ∧
    ¬(TopologyByExample.CompactTests.KThree X) ∧
    LocallyCompactSpace X

/-- TBE-OP-11308. Does there exist a topological space that is k-Menger, is not a
$k_{\omega,1}$-space, and is symmetrizable? -/
def RankedTriple0206 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .compact .fin .sequence X ∧
    ¬(TopologyByExample.CompactTests.KOmega false X) ∧
    TopologyByExample.Develop.Symmetrizable X

/-- TBE-OP-11309. Does there exist a topological space that is countably metacompact, has a
σ-locally finite $k$-network, and is not submetacompact? -/
def RankedTriple0208 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountablyMetacompactSpace X ∧
    TopologyByExample.SigmaLocallyFiniteKNetwork X ∧
    ¬(TopologyByExample.SubmetacompactSpace X)

/-- TBE-OP-11310. Does there exist a topological space that is Menger, has the Scott
topology, and is not σ-compact? -/
def RankedTriple0222 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .point .fin .sequence X ∧
    TopologyByExample.ScottTopologySpace X ∧
    ¬(SigmaCompactSpace X)

/-- TBE-OP-11311. Does there exist a topological space that does not have countable spread,
has a $G_\delta$-diagonal, and is ω-Lindelöf? -/
def RankedTriple0230 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountableSpread X) ∧
    IsGδ (Set.diagonal X) ∧
    TopologyByExample.CoverGames.CountableSubcover .omega X

/-- TBE-OP-11312. Does there exist a topological space that has open homeomorphism orbits,
has a torsion homeomorphism group, and is not well-based? -/
def RankedTriple0235 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.OpenOrbitsSpace X ∧
    TopologyByExample.TorsionHomeomorphismGroup X ∧
    ¬(TopologyByExample.RadialMore.WellBased X)

/-- TBE-OP-11313. Does there exist a topological space that does not have density at most
continuum, has $G_\delta$ points, and is k-Lindelöf? -/
def RankedTriple0244 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.Cardinals.density X ≤ Cardinal.continuum) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.CountableSubcover .compact X

/-- TBE-OP-11314. Does there exist a topological space that is not a Baire space, is locally
compact, and is semi-Hausdorff? -/
def RankedTriple0251 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(BaireSpace X) ∧
    LocallyCompactSpace X ∧
    TopologyByExample.SemiHausdorffSpace X

/-- TBE-OP-11315. Does there exist a topological space that is not quasi-sober, is weakly
first countable, and is well-filtered? -/
def RankedTriple0252 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(QuasiSober X) ∧
    TopologyByExample.RadialMore.Weak X ∧
    TopologyByExample.WellFilteredSpace X

/-- TBE-OP-11316. Does there exist a topological space that satisfies the countable chain
condition, is not separable, and has a σ-locally finite network? -/
def RankedTriple0255 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    ¬(TopologicalSpace.SeparableSpace X) ∧
    TopologyByExample.SigmaLocallyFiniteNetwork X

/-- TBE-OP-11317. Does there exist a topological space that is not a Baire space, is
core-compact, and is locally arc connected? -/
def RankedTriple0257 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(BaireSpace X) ∧
    TopologyByExample.CoreCompactSpace X ∧
    TopologyByExample.LocallyArcConnectedSpace X

/-- TBE-OP-11318. Does there exist a topological space that has a countable dispersion set,
is locally injectively path connected, and does not have torsion-free homology? -/
def RankedTriple0261 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HasCountableDispersionSet X ∧
    TopologyByExample.LocallyInjectivelyPathConnectedSpace X ∧
    ¬(TopologyByExample.TorsionFreeHomologySpace X)

/-- TBE-OP-11319. Does there exist a topological space that has closed retracts, is not
locally injectively path connected, and is locally path connected? -/
def RankedTriple0262 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.ClosedRetracts X ∧
    ¬(TopologyByExample.LocallyInjectivelyPathConnectedSpace X) ∧
    LocallyPathConnectedSpace X

/-- TBE-OP-11320. Does there exist a topological space that has cardinality less than
$\mathfrak{c}$, is R₀, and does not have trivial first homology? -/
def RankedTriple0265 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Cardinal.mk X < Cardinal.continuum ∧
    R0Space X ∧
    ¬(TopologyByExample.TrivialFirstHomologySpace X)

/-- TBE-OP-11321. Does there exist a topological space that is hereditarily paracompact, is
compactly generated, and is not pseudoradial? -/
def RankedTriple0274 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.HereditarilyParacompactSpace X ∧
    CompactlyGeneratedSpace X ∧
    ¬(TopologyByExample.RadialMore.Pseudo X)

/-- TBE-OP-11322. Does there exist a topological space that is locally countable, is
σ-connected, and is not an F-space in the zero-set sense? -/
def RankedTriple0279 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyCountableSpace X ∧
    TopologyByExample.RadialMore.SigmaConnected X ∧
    ¬(TopologyByExample.ZeroSetFSpace X)

/-- TBE-OP-11323. Does there exist a topological space that is not countable-dimensional, has
$G_\delta$ points, and is ω-Rothberger? -/
def RankedTriple0280 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.Wins .omega .one .sequence X

/-- TBE-OP-11324. Does there exist a topological space that has a basis of compact open sets,
is not totally path disconnected, and has unique sequential limits? -/
def RankedTriple0293 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PrespectralSpace X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X) ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-11325. Does there exist a topological space that is locally compact, is not
strongly Choquet, and is well-filtered? -/
def RankedTriple0299 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧
    ¬(TopologyByExample.StronglyChoquetSpace X) ∧
    TopologyByExample.WellFilteredSpace X

/-- TBE-OP-11326. Does there exist a topological space that is locally Hausdorff, is
ω-Rothberger, and is not totally path disconnected? -/
def RankedTriple0308 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocallyHausdorffSpace X ∧
    TopologyByExample.CoverGames.Wins .omega .one .sequence X ∧
    ¬(TopologyByExample.TotallyPathDisconnectedSpace X)

/-- TBE-OP-11327. Does there exist a topological space that has a $G_\delta$-diagonal, is
k-Lindelöf, and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0316 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGδ (Set.diagonal X) ∧
    TopologyByExample.CoverGames.CountableSubcover .compact X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11328. Does there exist a topological space that does not satisfy the countable
chain condition, is extremally disconnected, and has finitely generated total homology? -/
def RankedTriple0321 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) ∧
    ExtremallyDisconnected X ∧
    TopologyByExample.FinitelyGeneratedHomologySpace X

/-- TBE-OP-11329. Does there exist a topological space that is not separable, has a σ-locally
finite $k$-network, and is weakly Lindelöf? -/
def RankedTriple0323 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologicalSpace.SeparableSpace X) ∧
    TopologyByExample.SigmaLocallyFiniteKNetwork X ∧
    TopologyByExample.WeaklyLindelofSpace X

/-- TBE-OP-11330. Does there exist a topological space that satisfies the countable chain
condition, does not have countable extent, and is finite-dimensional? -/
def RankedTriple0329 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    (¬(∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s))) ∧
    TopologyByExample.FiniteDimensionalSpace X

/-- TBE-OP-11331. Does there exist a topological space that is not countable-dimensional, is
finite-dimensional, and has unique sequential limits? -/
def RankedTriple0335 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.CountableDimensionalSpace X) ∧
    TopologyByExample.FiniteDimensionalSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X

/-- TBE-OP-11332. Does there exist a topological space that is countable-dimensional, has
countable spread, and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0340 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDimensionalSpace X ∧
    TopologyByExample.CountableSpread X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11333. Does there exist a topological space that is finite-dimensional, is not
pseudonormal, and is strongly locally homogeneous? -/
def RankedTriple0343 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FiniteDimensionalSpace X ∧
    ¬(TopologyByExample.PseudonormalSpace X) ∧
    TopologyByExample.StronglyLocallyHomogeneousSpace X

/-- TBE-OP-11334. Does there exist a topological space that is countable-dimensional, has
unique sequential limits, and is not well-filtered? -/
def RankedTriple0348 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CountableDimensionalSpace X ∧
    TopologyByExample.UniqueSequentialLimitsSpace X ∧
    ¬(TopologyByExample.WellFilteredSpace X)

/-- TBE-OP-11335. Does there exist a topological space that satisfies the countable chain
condition, is a cut-point space, and has no countable dispersion set? -/
def RankedTriple0353 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) ∧
    TopologyByExample.CutPointSpace X ∧
    ¬(TopologyByExample.HasCountableDispersionSet X)

/-- TBE-OP-11336. Does there exist a topological space that does not have cardinality at most
$\mathfrak{c}$, has $G_\delta$ points, and is strategically Menger? -/
def RankedTriple0362 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(Cardinal.mk X ≤ Cardinal.continuum) ∧
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.Wins .point .fin .history X

/-- TBE-OP-11337. Does there exist a topological space that is $\alpha_{4}$, contains a copy
of $\beta\mathbb{N}$, and is pseudoradial? -/
def RankedTriple0365 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.Alpha.Space .four X ∧
    TopologyByExample.ContainsBetaNat X ∧
    TopologyByExample.RadialMore.Pseudo X

/-- TBE-OP-11338. Does there exist a topological space that is $LC^1$, is not locally simply
connected, and is R₀? -/
def RankedTriple0376 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.LocalHomotopy.LCOne (X) ∧
    ¬(TopologyByExample.LocalHomotopy.LocalSimple (X)) ∧
    R0Space X

/-- TBE-OP-11339. Does there exist a topological space that is not aspherical, has dimension
at most one, and has $G_\delta$ points? -/
def RankedTriple0383 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.AsphericalSpace X) ∧
    TopologyByExample.DimAtMostOneSpace X ∧
    (∀ x : X, IsGδ ({x} : Set X))

/-- TBE-OP-11340. Does there exist a topological space that does not have dimension at most
one, is locally countable, and is normal? -/
def RankedTriple0388 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬(TopologyByExample.DimAtMostOneSpace X) ∧
    TopologyByExample.LocallyCountableSpace X ∧
    NormalSpace X

/-- TBE-OP-11341. Does there exist a topological space that is a $k_1$-space, is not a
$k_3$-space, and is KC? -/
def RankedTriple0390 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactlyCoherentSpace X ∧
    ¬(TopologyByExample.CompactTests.KThree X) ∧
    TopologyByExample.KCSpace X

/-- TBE-OP-11342. Does there exist a topological space that has the fixed-point property, is
submetacompact, and is not a D-space in the sense of van Douwen? -/
def RankedTriple0397 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.FixedPointProperty X ∧
    TopologyByExample.SubmetacompactSpace X ∧
    ¬(TopologyByExample.VanDouwenDSpace (X))

/-- TBE-OP-11343. Does there exist a topological space that has $G_\delta$ points, is
Rothberger, and is not subparacompact? -/
def RankedTriple0400 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    (∀ x : X, IsGδ ({x} : Set X)) ∧
    TopologyByExample.CoverGames.Wins .point .one .sequence X ∧
    ¬(TopologyByExample.SubparacompactSpace X)

/-- TBE-OP-11344. Does there exist a topological space that is $LC$, is not locally
contractible, and is R₀? -/
def RankedTriple0401 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyContractibleSpace (X) ∧
    ¬(TopologyByExample.LocalHomotopy.LocalContractible (X)) ∧
    R0Space X

/-- TBE-OP-11345. Does there exist a topological space that is a $G_\delta$ space, is Menger,
and does not have weight at most $\mathfrak{c}$? -/
def RankedTriple0412 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.GDeltaSpace X ∧
    TopologyByExample.CoverGames.Wins .point .fin .sequence X ∧
    ¬(TopologyByExample.WeightAtMostContinuum X)

/-- TBE-OP-11346. Does there exist a topological space that is Menger, has the Scott
topology, and is not strategically k-Rothberger? -/
def RankedTriple0416 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    TopologyByExample.CoverGames.Wins .point .fin .sequence X ∧
    TopologyByExample.ScottTopologySpace X ∧
    ¬(TopologyByExample.CoverGames.Wins .compact .one .history X)

end TopologyByExample.OpenProblems.FrontierMined
