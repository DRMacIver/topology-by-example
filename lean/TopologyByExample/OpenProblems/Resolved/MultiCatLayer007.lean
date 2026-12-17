/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard01
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.HomogeneousCellularity.Properties
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.RealcompactBetaBouquet
import TopologyByExample.Spaces.RigidTreeExamples
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.TinyBundle064
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin014
public import TopologyByExample.Theorems.SparseTwin015
import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.SparseTwin064
public import TopologyByExample.Theorems.SparseTwin070
import TopologyByExample.Theorems.TinyBundle005
public import TopologyByExample.Theorems.SparseTwin076
public import TopologyByExample.Theorems.SparseTwin077
public import TopologyByExample.Theorems.SparseTwin078
public import TopologyByExample.Theorems.SparseTwin083
public import TopologyByExample.Theorems.SparseTwin085
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TriageBatch4Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.BranchP

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer007`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CuratedWitnesses/HomogeneousCellularityAlephOne.lean
section _Consolidated_001

/-!
# Witnesses from a compact homogeneous space of cellularity `ℵ₁`

The homogeneous compact Hausdorff space `HomogeneousCellularityAlephOne` has an uncountable family
of pairwise disjoint nonempty open sets, so it fails the countable chain condition. Being compact
it is countably compact, pseudocompact, `σ`-compact and weakly locally compact.

These facts settle TBE-OP-8821, 8822, 8908, 8985 and 9082 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.HomogeneousCellularityAlephOne

open FrontierMined TopologyByExample.HomogeneousCellularity

/-- The compact homogeneous space of cellularity `ℵ₁`, as a carrier for the witnesses below. -/
abbrev X : Type := TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne

/-- TBE-OP-8821: a countably compact homogeneous space without the countable chain condition. -/
theorem op8821 : Curated100Frontier8821 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8822: a homogeneous `σ`-compact space without the countable chain condition. -/
theorem op8822 : Curated100Frontier8822 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8908: a compact homogeneous space without the countable chain condition. -/
theorem op8908 : Curated100Frontier8908 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-8985: a homogeneous pseudocompact space without the countable chain condition. -/
theorem op8985 : Curated100Frontier8985 :=
  ⟨X, inferInstance, inferInstance, inferInstance, HomogeneousCellularityAlephOne.not_ccc⟩

/-- TBE-OP-9082: a homogeneous `σ`-locally compact space without the countable chain
condition. -/
theorem op9082 : Curated100Frontier9082 :=
  ⟨X, inferInstance, inferInstance,
    sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace,
    HomogeneousCellularityAlephOne.not_ccc⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.HomogeneousCellularityAlephOne

end

end _Consolidated_001

-- Source: CuratedWitnesses/RigidCardinalTreeDensePointExtension.lean
section _Consolidated_002

/-!
# Witnesses from the dense point extension of the rigid cardinal tree

Adjoin to the rigid labelled tree one point whose neighbourhoods are the sets with nowhere dense
complement. The resulting space is rigid, connected, sequentially discrete and has the fixed point
property; it is meagre in itself, not Lindelöf, not normal and fails the countable chain condition.
Hence it is not `σ`-compact and not fully $T_4$. A connected extremally disconnected space is
hyperconnected, and a hyperconnected space satisfies the countable chain condition, so the space
is not extremally disconnected.

These facts settle TBE-OP-7922, 9083 and 10850 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace
  TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidCardinalTreeDensePointExtension

open FrontierMined TopologyByExample.Spaces

/-- The dense point extension of the rigid cardinal tree, as a carrier for the witnesses below. -/
abbrev X : Type := RigidTree.DenseExtension

/-- TBE-OP-7922: a rigid sequentially discrete space that is not extremally disconnected. -/
theorem op7922 : Curated100Frontier7922 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ =>
    have := preirreducibleSpace_of_extremallyDisconnected_of_preconnectedSpace (X := X)
    RigidTree.DenseExtension.not_countableChainCondition
      countableChainCondition_of_preirreducibleSpace⟩

/-- TBE-OP-9083: a rigid space that fails the countable chain condition and is not fully
`T₄`. -/
theorem op9083 : Curated100Frontier9083 :=
  ⟨X, inferInstance, inferInstance, RigidTree.DenseExtension.not_countableChainCondition,
    fun _ => RigidTree.DenseExtension.not_normalSpace inferInstance⟩

/-- TBE-OP-10850: a space with the fixed point property that is meagre in itself and is not
`σ`-compact. -/
theorem op10850 : Curated100Frontier10850 :=
  ⟨X, inferInstance, inferInstance, RigidTree.DenseExtension.not_not_isMeagre_univ,
    fun _ => RigidTree.DenseExtension.not_lindelofSpace inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidCardinalTreeDensePointExtension

end

end _Consolidated_002

-- Source: CuratedWitnesses/RigidOrderedTree.lean
section _Consolidated_003

/-!
# Witnesses from the rigid ordered tree

The rigid ordered tree is rigid and linearly orderable, hence radial, but it is not countably
tight. A sequential space is countably tight and a first-countable space is sequential, so the
tree is neither sequential nor first-countable.

These facts settle TBE-OP-8832 and 8920 in ZFC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidOrderedTree

open FrontierMined TopologyByExample.Spaces

/-- The rigid ordered tree, as a carrier for the witnesses below. -/
abbrev X : Type := OrderedTree.X

private theorem radialSpace : RadialSpace X :=
  CompactHausdorff.linearlyOrderable_radial OrderedTree.linearlyOrderable

private theorem not_sequentialSpace : ¬SequentialSpace X := fun _ =>
  OrderedTree.not_countablyTightSpace CompactHausdorff.sequential_countablyTight

/-- TBE-OP-8832: a radial rigid space that is not first-countable. -/
theorem op8832 : Curated100Frontier8832 :=
  ⟨X, inferInstance, radialSpace, inferInstance, fun _ => not_sequentialSpace inferInstance⟩

/-- TBE-OP-8920: a radial rigid space that is not sequential. -/
theorem op8920 : Curated100Frontier8920 :=
  ⟨X, inferInstance, radialSpace, inferInstance, not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedWitnesses.RigidOrderedTree

end

end _Consolidated_003

-- Source: ExploitAudit/CuratedHomogeneousCellularity.lean
section _Consolidated_004

/-!
# Curated frontier rows witnessed by Homogeneous compactum of cellularity ℵ₁

Each row below asks for a space with three listed properties; the space
`TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne` has them, by its recorded
properties and the library's implication theorems.

Found by the leaderboard-exploit audit: the row was already witnessed by a space of the library.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity

open TopologyByExample.OpenProblems.FrontierMined

theorem derive8821Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
theorem derive8821 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (CountablyCompactSpace X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : CountablyCompactSpace X := (@derive8821Rule0 X t h0)
  exact ⟨h3, h2, h1⟩

/-- TBE-OP-8821: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op8821 : Curated100Frontier8821 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive8821 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩

theorem derive8822Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
theorem derive8822 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (SigmaCompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : SigmaCompactSpace X := (@derive8822Rule0 X t h0)
  exact ⟨h2, h3, h1⟩

/-- TBE-OP-8822: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op8822 : Curated100Frontier8822 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive8822 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩


theorem derive8908 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (CompactSpace X) ∧
    (TopologyByExample.HomogeneousSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  exact ⟨h0, h2, h1⟩

/-- TBE-OP-8908: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op8908 : Curated100Frontier8908 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive8908 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩

theorem derive8985Rule0 (X : Type u) [TopologicalSpace X] [CountablyCompactSpace X] :
    TopologyByExample.PseudocompactSpace X :=
    inferInstance
theorem derive8985Rule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
theorem derive8985 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologyByExample.PseudocompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : CountablyCompactSpace X := (@derive8985Rule1 X t h0)
  have h4 : TopologyByExample.PseudocompactSpace X := (@derive8985Rule0 X t h3)
  exact ⟨h2, h4, h1⟩

/-- TBE-OP-8985: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op8985 : Curated100Frontier8985 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive8985 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩

theorem derive9082Rule0 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X]
    [WeaklyLocallyCompactSpace X] :
    SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X :=
    TopologyByExample.sigmaLocallyCompact_of_sigmaCompactSpace_of_weaklyLocallyCompactSpace
theorem derive9082Rule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
theorem derive9082Rule2 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    WeaklyLocallyCompactSpace X :=
    inferInstance
theorem derive9082 (X : Type) [t : TopologicalSpace X] (h0 : CompactSpace X) (h1 : ¬(∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) (h2 :
    TopologyByExample.HomogeneousSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) ∧
    (¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable))
        := by
  have h3 : SigmaCompactSpace X := (@derive9082Rule1 X t h0)
  have h4 : WeaklyLocallyCompactSpace X := (@derive9082Rule2 X t h0)
  have h5 : SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X := (@derive9082Rule0 X t h3 h4)
  exact ⟨h2, h5, h1⟩

/-- TBE-OP-9082: witnessed by Homogeneous compactum of cellularity ℵ₁ (content space
`homogeneous-cellularity-aleph-one`). -/
theorem op9082 : Curated100Frontier9082 :=
  ⟨TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne, inferInstance,
    derive9082 TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne
        inferInstance
        TopologyByExample.HomogeneousCellularity.HomogeneousCellularityAlephOne.not_ccc
        inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedHomogeneousCellularity

end

end _Consolidated_004

-- Source: RealcompactBetaBouquet.lean
section _Consolidated_005

/-!
# Further properties of the realcompact bouquet over the ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet

open FrontierMined ListWedge

private theorem has_containsBetaNat : ContainsBetaNat BetaBouquet := inferInstance

private theorem has_hasDispersionPoint : HasDispersionPoint BetaBouquet := inferInstance

private theorem has_biconnected : BiconnectedSpace BetaBouquet :=
  inferInstance

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace BetaBouquet) := by
  intro h
  apply BetaBouquet.not_radialSpace
  exact CompactHausdorff.frechetUrysohn_radial

private theorem no_sequential : ¬(SequentialSpace BetaBouquet) := by
  intro h
  apply BetaBouquet.not_countablyTightSpace
  exact CompactHausdorff.sequential_countablyTight

/-- TBE-OP-7769 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op7769 : Curated100Frontier7769 :=
  ⟨BetaBouquet, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    BetaBouquet.realcompactSpace⟩

/-- TBE-OP-8142 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op8142 : Curated100Frontier8142 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, has_containsBetaNat,
    BetaBouquet.realcompactSpace⟩

/-- TBE-OP-8858 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op8858 : Curated100Frontier8858 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_hereditarilyParacompactSpace⟩

/-- TBE-OP-9311 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9311 : Curated100Frontier9311 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_completelyNormalSpace⟩

/-- TBE-OP-9408 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9408 : Curated100Frontier9408 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_perfectlyNormalSpace⟩

/-- TBE-OP-9583 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op9583 : Curated100Frontier9583 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_countablyTightSpace⟩

/-- TBE-OP-10046 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10046 : Curated100Frontier10046 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    no_frechetUrysohn⟩

/-- TBE-OP-10093 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10093 : Curated100Frontier10093 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    no_sequential⟩

/-- TBE-OP-10292 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10292 : Curated100Frontier10292 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, BetaBouquet.realcompactSpace,
    BetaBouquet.not_submetrizableSpace⟩

/-- TBE-OP-10297 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10297 : Curated100Frontier10297 :=
  ⟨BetaBouquet, inferInstance, has_biconnected, BetaBouquet.realcompactSpace,
    BetaBouquet.not_radialSpace⟩

/-- TBE-OP-10323 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10323 : Curated100Frontier10323 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_submetrizableSpace⟩

/-- TBE-OP-10324 follows from the realcompact bouquet over the ultrafilter space. -/
theorem op10324 : Curated100Frontier10324 :=
  ⟨BetaBouquet, inferInstance, has_hasDispersionPoint, BetaBouquet.realcompactSpace,
    BetaBouquet.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.RealcompactBetaBouquet

end

end _Consolidated_005

-- Source: RigidDispersion.lean
section _Consolidated_006

/-!
# Rigid trees and their one-point extensions

The tree is rigid because its vertices have distinct least cardinalities of
accumulating sets. Attaching a point adherent to every nonempty open set
produces a connected space. Removing that point recovers the original tree,
so it is a dispersion point. The choice of neighbourhoods at this point
controls whether compact subsets are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.RigidDispersion

open Spaces FrontierMined

public section

/-! ## The extension by dense open sets -/

/-- TBE-OP-6948 — rigid, sequentially discrete, not Hausdorff. -/
theorem op6948 : Curated100Frontier6948 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-6953 — rigid, sequentially discrete, not Urysohn. -/
theorem op6953 : Curated100Frontier6953 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-6964 — rigid, sequentially discrete, not functionally Hausdorff. -/
theorem op6964 : Curated100Frontier6964 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7111 — biconnected, rigid, not countable. -/
theorem op7111 : Curated100Frontier7111 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountable⟩

/-- TBE-OP-7119 — has a dispersion point, rigid, not countable. -/
theorem op7119 : Curated100Frontier7119 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountable⟩

/-- TBE-OP-7140 — rigid, T₁, not functionally Hausdorff. -/
theorem op7140 : Curated100Frontier7140 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7152 — rigid, T₁, not Urysohn. -/
theorem op7152 : Curated100Frontier7152 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7248 — has a dispersion point, sequentially discrete, not countable chain
condition. -/
theorem op7248 : Curated100Frontier7248 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-7254 — has a dispersion point, sequentially discrete, not Lindelöf. -/
theorem op7254 : Curated100Frontier7254 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-7255 — has a dispersion point, sequentially discrete, not second category. -/
theorem op7255 : Curated100Frontier7255 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, not_not_intro
    (RigidTree.isMeagre_univ_extension true)⟩

/-- TBE-OP-7257 — has a dispersion point, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op7257 : Curated100Frontier7257 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-7271 — rigid, sequentially discrete, not submetrizable. -/
theorem op7271 : Curated100Frontier7271 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7272 — rigid, sequentially discrete, not totally separated. -/
theorem op7272 : Curated100Frontier7272 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7277 — rigid, T₁, not Hausdorff. -/
theorem op7277 : Curated100Frontier7277 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7294 — rigid, unique sequential limits, not functionally Hausdorff. -/
theorem op7294 : Curated100Frontier7294 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7300 — rigid, totally path disconnected, not Hausdorff. -/
theorem op7300 : Curated100Frontier7300 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7301 — rigid, totally path disconnected, not functionally Hausdorff. -/
theorem op7301 : Curated100Frontier7301 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7317 — fixed-point property, rigid, not Lindelöf. -/
theorem op7317 : Curated100Frontier7317 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-7396 — has a dispersion point, rigid, not countable tightness. -/
theorem op7396 : Curated100Frontier7396 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountablyTight Dispersion.closed_countable (RigidTree.crowded_extension
    true)⟩

/-- TBE-OP-7414 — has a dispersion point, rigid, not hereditarily Lindelöf. -/
theorem op7414 : Curated100Frontier7414 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-7419 — has a dispersion point, rigid, not Lindelöf. -/
theorem op7419 : Curated100Frontier7419 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-7433 — rigid, totally path disconnected, not Urysohn. -/
theorem op7433 : Curated100Frontier7433 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7437 — rigid, unique sequential limits, not Urysohn. -/
theorem op7437 : Curated100Frontier7437 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7459 — fixed-point property, rigid, not countable tightness. -/
theorem op7459 : Curated100Frontier7459 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountablyTight Dispersion.closed_countable (RigidTree.crowded_extension
    true)⟩

/-- TBE-OP-7464 — fixed-point property, rigid, not countable chain condition. -/
theorem op7464 : Curated100Frontier7464 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-7469 — fixed-point property, rigid, not weight at most $\mathfrak{c}$. -/
theorem op7469 : Curated100Frontier7469 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-7489 — has a dispersion point, sequentially discrete, not hereditarily
Lindelöf. -/
theorem op7489 : Curated100Frontier7489 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-7495 — rigid, sequentially discrete, not totally disconnected. -/
theorem op7495 : Curated100Frontier7495 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.not_totallyDisconnectedSpace_extension true)⟩

/-- TBE-OP-7498 — KC square, rigid, not Urysohn. -/
theorem op7498 : Curated100Frontier7498 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7499 — has a dispersion point, rigid, not countable chain condition. -/
theorem op7499 : Curated100Frontier7499 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-7516 — biconnected, rigid, not hereditarily Lindelöf. -/
theorem op7516 : Curated100Frontier7516 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-7525 — KC square, rigid, not functionally Hausdorff. -/
theorem op7525 : Curated100Frontier7525 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7530 — KC, rigid, not Urysohn. -/
theorem op7530 : Curated100Frontier7530 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7537 — has a dispersion point, rigid, not separable. -/
theorem op7537 : Curated100Frontier7537 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notSeparable Dispersion.closed_countable⟩

/-- TBE-OP-7547 — has a dispersion point, rigid, not hereditarily separable. -/
theorem op7547 : Curated100Frontier7547 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notHereditarilySeparable Dispersion.closed_countable⟩

/-- TBE-OP-7562 — KC, rigid, not functionally Hausdorff. -/
theorem op7562 : Curated100Frontier7562 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_t2Space_extension true inferInstance⟩

/-- TBE-OP-7565 — rigid, unique sequential limits, not Hausdorff. -/
theorem op7565 : Curated100Frontier7565 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7622 — has a dispersion point, sequentially discrete, not Baire. -/
theorem op7622 : Curated100Frontier7622 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notBaire
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-7625 — has a dispersion point, sequentially discrete, not weight at most
$\mathfrak{c}$. -/
theorem op7625 : Curated100Frontier7625 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-7630 — KC square, rigid, not Hausdorff. -/
theorem op7630 : Curated100Frontier7630 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7658 — KC, rigid, not Hausdorff. -/
theorem op7658 : Curated100Frontier7658 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.not_t2Space_extension true⟩

/-- TBE-OP-7666 — biconnected, rigid, not hereditarily separable. -/
theorem op7666 : Curated100Frontier7666 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notHereditarilySeparable Dispersion.closed_countable⟩

/-- TBE-OP-7724 — has a dispersion point, rigid, not σ-compact. -/
theorem op7724 : Curated100Frontier7724 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notSigmaCompact Dispersion.closed_countable⟩

/-- TBE-OP-7809 — fixed-point property, rigid, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op7809 : Curated100Frontier7809 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-7836 — has a dispersion point, rigid, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op7836 : Curated100Frontier7836 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-7849 — biconnected, rigid, not σ-compact. -/
theorem op7849 : Curated100Frontier7849 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notSigmaCompact Dispersion.closed_countable⟩

/-- TBE-OP-7963 — biconnected, rigid, not cardinality less than $\mathfrak{c}$. -/
theorem op7963 : Curated100Frontier7963 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, ((Cardinal.cantor _).trans
    (RigidTree.two_pow_continuum_lt_mk_extension true)).le.not_gt⟩

/-- TBE-OP-8003 — anticompact, has a dispersion point, not countable chain condition. -/
theorem op8003 : Curated100Frontier8003 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-8008 — has a dispersion point, rigid, not cardinality less than
$\mathfrak{c}$. -/
theorem op8008 : Curated100Frontier8008 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, ((Cardinal.cantor _).trans
    (RigidTree.two_pow_continuum_lt_mk_extension true)).le.not_gt⟩

/-- TBE-OP-8029 — has a dispersion point, rigid, not weight at most $\mathfrak{c}$. -/
theorem op8029 : Curated100Frontier8029 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-8051 — biconnected, rigid, not countable tightness. -/
theorem op8051 : Curated100Frontier8051 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notCountablyTight Dispersion.closed_countable (RigidTree.crowded_extension
    true)⟩

/-- TBE-OP-8052 — biconnected, rigid, not Lindelöf. -/
theorem op8052 : Curated100Frontier8052 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-8224 — anticompact, has a dispersion point, not second category. -/
theorem op8224 : Curated100Frontier8224 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, not_not_intro
    (RigidTree.isMeagre_univ_extension true)⟩

/-- TBE-OP-8239 — biconnected, rigid, not separable. -/
theorem op8239 : Curated100Frontier8239 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    CountableClosed.notSeparable Dispersion.closed_countable⟩

/-- TBE-OP-8404 — biconnected, rigid, not countable chain condition. -/
theorem op8404 : Curated100Frontier8404 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-8616 — biconnected, rigid, not weight at most $\mathfrak{c}$. -/
theorem op8616 : Curated100Frontier8616 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-8617 — biconnected, rigid, not cardinality at most $2^{\mathfrak{c}}$. -/
theorem op8617 : Curated100Frontier8617 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-8658 — rigid, not countable chain condition, not paracompact. -/
theorem op8658 : Curated100Frontier8658 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), RigidTree.DenseExtension.not_paracompactSpace⟩

/-- TBE-OP-8783 — anticompact, has a dispersion point, not Baire. -/
theorem op8783 : Curated100Frontier8783 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notBaire
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-8849 — rigid, not countable chain condition, not hereditarily paracompact. -/
theorem op8849 : Curated100Frontier8849 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true),
    RigidTree.DenseExtension.not_hereditarilyParacompactSpace⟩

/-- TBE-OP-9110 — has a dispersion point, not countable chain condition, not has a
nontrivial convergent sequence. -/
theorem op9110 : Curated100Frontier9110 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), CountableClosed.noSequence
    Dispersion.closed_countable⟩

/-- TBE-OP-9334 — has a dispersion point, not has a nontrivial convergent sequence, not
second category. -/
theorem op9334 : Curated100Frontier9334 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, CountableClosed.noSequence
    Dispersion.closed_countable, not_not_intro (RigidTree.isMeagre_univ_extension true)⟩

/-- TBE-OP-9435 — has a dispersion point, not Baire, not has a nontrivial convergent
sequence. -/
theorem op9435 : Curated100Frontier9435 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notBaire (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), CountableClosed.noSequence
    Dispersion.closed_countable⟩

/-- TBE-OP-9463 — anticompact, biconnected, not countable chain condition. -/
theorem op9463 : Curated100Frontier9463 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-9467 — biconnected, sequentially discrete, not countable chain condition. -/
theorem op9467 : Curated100Frontier9467 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-9498 — fixed-point property, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op9498 : Curated100Frontier9498 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-9537 — fixed-point property, sequentially discrete, not countable chain
condition. -/
theorem op9537 : Curated100Frontier9537 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notCCC
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-9690 — fixed-point property, sequentially discrete, not hereditarily
Lindelöf. -/
theorem op9690 : Curated100Frontier9690 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_hereditarilyLindelofSpace⟩

/-- TBE-OP-9764 — rigid, not countable chain condition, not normal. -/
theorem op9764 : Curated100Frontier9764 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), RigidTree.not_normalSpace_extension true⟩

/-- TBE-OP-9836 — biconnected, not countable chain condition, not has a nontrivial
convergent sequence. -/
theorem op9836 : Curated100Frontier9836 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), CountableClosed.noSequence
    Dispersion.closed_countable⟩

/-- TBE-OP-9852 — fixed-point property, sequentially discrete, not weight at most
$\mathfrak{c}$. -/
theorem op9852 : Curated100Frontier9852 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-9977 — fixed-point property, sequentially discrete, not Lindelöf. -/
theorem op9977 : Curated100Frontier9977 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace⟩

/-- TBE-OP-10400 — biconnected, sequentially discrete, not cardinality at most
$2^{\mathfrak{c}}$. -/
theorem op10400 : Curated100Frontier10400 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance,
    (RigidTree.two_pow_continuum_lt_mk_extension true).not_ge⟩

/-- TBE-OP-10499 — rigid, not completely normal, not countable chain condition. -/
theorem op10499 : Curated100Frontier10499 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, fun _ ↦
    RigidTree.not_normalSpace_extension true inferInstance, Apex.notCCC (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true)⟩

/-- TBE-OP-10559 — biconnected, sequentially discrete, not weight at most
$\mathfrak{c}$. -/
theorem op10559 : Curated100Frontier10559 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, inferInstance, Apex.notWeight
    (Dispersion.incl true) (Dispersion.embedding RigidTree.Tree true)
    RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-10589 — fixed-point property, not Lindelöf, not second category. -/
theorem op10589 : Curated100Frontier10589 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance,
    RigidTree.DenseExtension.not_lindelofSpace, not_not_intro (RigidTree.isMeagre_univ_extension
    true)⟩

/-- TBE-OP-10616 — fixed-point property, not Baire, not σ-compact. -/
theorem op10616 : Curated100Frontier10616 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notBaire (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), CountableClosed.notSigmaCompact
    Dispersion.closed_countable⟩

/-- TBE-OP-10876 — fixed-point property, not Baire, not Lindelöf. -/
theorem op10876 : Curated100Frontier10876 :=
  ⟨RigidTree.DenseExtension, inferInstance, inferInstance, Apex.notBaire (Dispersion.incl true)
    (Dispersion.embedding RigidTree.Tree true), RigidTree.DenseExtension.not_lindelofSpace⟩

/-! ## The cofinite extension -/

/-- TBE-OP-7408 — rigid, totally path disconnected, not KC. -/
theorem op7408 : Curated100Frontier7408 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, Dispersion.not_kc_false
    (X := RigidTree.Tree)⟩

/-- TBE-OP-7416 — rigid, totally path disconnected, not KC square. -/
theorem op7416 : Curated100Frontier7416 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    Dispersion.not_kc_false (X := RigidTree.Tree) kcSpace_of_kcSquare⟩

/-- TBE-OP-7549 — rigid, T₁, not KC square. -/
theorem op7549 : Curated100Frontier7549 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    Dispersion.not_kc_false (X := RigidTree.Tree) kcSpace_of_kcSquare⟩

/-- TBE-OP-7695 — rigid, unique sequential limits, not KC. -/
theorem op7695 : Curated100Frontier7695 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, Dispersion.not_kc_false
    (X := RigidTree.Tree)⟩

/-- TBE-OP-7706 — rigid, unique sequential limits, not KC square. -/
theorem op7706 : Curated100Frontier7706 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, fun _ ↦
    Dispersion.not_kc_false (X := RigidTree.Tree) kcSpace_of_kcSquare⟩

/-- TBE-OP-7869 — rigid, T₁, not KC. -/
theorem op7869 : Curated100Frontier7869 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, Dispersion.not_kc_false
    (X := RigidTree.Tree)⟩

/-- TBE-OP-9935 — has a dispersion point, unique sequential limits, not KC. -/
theorem op9935 : Curated100Frontier9935 :=
  ⟨RigidTree.CofiniteExtension, inferInstance, inferInstance, inferInstance, Dispersion.not_kc_false
    (X := RigidTree.Tree)⟩

/-! ## Two roots -/

/-- TBE-OP-6878 — rigid, totally disconnected, not Urysohn. -/
theorem op6878 : Curated100Frontier6878 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, fun _ ↦ SecondRoot.not_t2Space
    inferInstance⟩

/-- TBE-OP-6881 — rigid, totally disconnected, not functionally Hausdorff. -/
theorem op6881 : Curated100Frontier6881 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, fun _ ↦ SecondRoot.not_t2Space
    inferInstance⟩

/-- TBE-OP-6938 — rigid, totally disconnected, not KC. -/
theorem op6938 : Curated100Frontier6938 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, SecondRoot.notKC⟩

/-- TBE-OP-6939 — rigid, totally disconnected, not KC square. -/
theorem op6939 : Curated100Frontier6939 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, fun _ ↦ SecondRoot.notKC
    kcSpace_of_kcSquare⟩

/-- TBE-OP-6943 — rigid, totally disconnected, not Hausdorff. -/
theorem op6943 : Curated100Frontier6943 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, SecondRoot.not_t2Space⟩

/-- TBE-OP-7057 — rigid, totally disconnected, not totally separated. -/
theorem op7057 : Curated100Frontier7057 :=
  ⟨SecondRoot.X, inferInstance, inferInstance, inferInstance, fun _ ↦ SecondRoot.not_t2Space
    inferInstance⟩

/-! ## The original tree -/

/-- TBE-OP-8850 — P-space, rigid, not first countable. -/
theorem op8850 : Curated100Frontier8850 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance,
    CountableClosed.notFirstCountable (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-9623 — P-space, rigid, not sequential. -/
theorem op9623 : Curated100Frontier9623 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, CountableClosed.notSequential
    (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-9732 — P-space, rigid, not Fréchet–Urysohn. -/
theorem op9732 : Curated100Frontier9732 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, CountableClosed.notFrechet
    (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-9768 — P-space, rigid, not countable tightness. -/
theorem op9768 : Curated100Frontier9768 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance,
    CountableClosed.notCountablyTight (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-10142 — P-space, rigid, not locally compact. -/
theorem op10142 : Curated100Frontier10142 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, fun _ ↦
    CountableClosed.notWeaklyLocallyCompact (Branch.closed_countable _) RigidTree.crowded
    inferInstance⟩

/-- TBE-OP-10393 — P-space, rigid, not locally path connected. -/
theorem op10393 : Curated100Frontier10393 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, Apex.notLocPathConnected id
    IsOpenEmbedding.id RigidTree.crowded⟩

/-- TBE-OP-10445 — P-space, rigid, not weakly locally compact. -/
theorem op10445 : Curated100Frontier10445 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance,
    CountableClosed.notWeaklyLocallyCompact (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-10460 — P-space, rigid, not core-compact. -/
theorem op10460 : Curated100Frontier10460 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, CountableClosed.notCoreCompact
    (Branch.closed_countable _) RigidTree.crowded⟩

/-- TBE-OP-10473 — P-space, rigid, not locally connected. -/
theorem op10473 : Curated100Frontier10473 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, Apex.notLocallyConnected id
    IsOpenEmbedding.id RigidTree.crowded⟩

/-- TBE-OP-11013 — P-space, rigid, not pseudocompact. -/
theorem op11013 : Curated100Frontier11013 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance, BranchCard.not_pseudocompact⟩

/-- TBE-OP-11065 — P-space, rigid, not limit point compact. -/
theorem op11065 : Curated100Frontier11065 :=
  ⟨RigidTree.Tree, inferInstance, BranchCard.pSpace, inferInstance,
    CountableClosed.notLimitPointCompact (Branch.closed_countable _)⟩

/-! ## Keeping the dense open sets -/

/-- TBE-OP-7104 — rigid, sequentially discrete, not sober. -/
theorem op7104 : Curated100Frontier7104 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-7671 — rigid, totally path disconnected, not sober. -/
theorem op7671 : Curated100Frontier7671 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-7692 — rigid, unique sequential limits, not sober. -/
theorem op7692 : Curated100Frontier7692 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-7759 — KC square, rigid, not sober. -/
theorem op7759 : Curated100Frontier7759 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-7788 — KC, rigid, not sober. -/
theorem op7788 : Curated100Frontier7788 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-8098 — anticompact, rigid, not sober. -/
theorem op8098 : Curated100Frontier8098 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-8248 — rigid, T₁, not sober. -/
theorem op8248 : Curated100Frontier8248 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, OpenDense.notSober⟩

/-- TBE-OP-8289 — rigid, not first countable, not sober. -/
theorem op8289 : Curated100Frontier8289 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.notFirstCountable DenseTree.closed
    DenseTree.crowded, OpenDense.notSober⟩

/-- TBE-OP-8335 — rigid, not Fréchet–Urysohn, not sober. -/
theorem op8335 : Curated100Frontier8335 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.notFrechet DenseTree.closed
    DenseTree.crowded, OpenDense.notSober⟩

/-- TBE-OP-8391 — rigid, not sequential, not sober. -/
theorem op8391 : Curated100Frontier8391 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.notSequential DenseTree.closed
    DenseTree.crowded, OpenDense.notSober⟩

/-- TBE-OP-9263 — rigid, not hereditarily Lindelöf, not sober. -/
theorem op9263 : Curated100Frontier9263 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, fun _ ↦ DenseTree.not_lindelofSpace inferInstance,
    OpenDense.notSober⟩

/-- TBE-OP-9449 — rigid, not countable tightness, not sober. -/
theorem op9449 : Curated100Frontier9449 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.notCountablyTight DenseTree.closed
    DenseTree.crowded, OpenDense.notSober⟩

/-- TBE-OP-9867 — hyperconnected, sequentially discrete, not weight at most
$\mathfrak{c}$. -/
theorem op9867 : Curated100Frontier9867 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-9895 — rigid, not has a nontrivial convergent sequence, not sober. -/
theorem op9895 : Curated100Frontier9895 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, CountableClosed.noSequence DenseTree.closed,
    OpenDense.notSober⟩

/-- TBE-OP-10101 — hyperconnected, totally path disconnected, not weight at most
$\mathfrak{c}$. -/
theorem op10101 : Curated100Frontier10101 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, inferInstance, DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-10229 — rigid, not sober, not weight at most $\mathfrak{c}$. -/
theorem op10229 : Curated100Frontier10229 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, OpenDense.notSober,
    DenseTree.not_weightAtMostContinuum⟩

/-- TBE-OP-10716 — rigid, not Lindelöf, not sober. -/
theorem op10716 : Curated100Frontier10716 :=
  ⟨DenseTree.Y, inferInstance, inferInstance, DenseTree.not_lindelofSpace, OpenDense.notSober⟩

/-! ## Three roots -/

/-- TBE-OP-7011 — rigid, totally disconnected, not coherent. -/
theorem op7011 : Curated100Frontier7011 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notCoherent⟩

/-- TBE-OP-7209 — rigid, totally disconnected, not unique sequential limits. -/
theorem op7209 : Curated100Frontier7209 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notUS⟩

/-- TBE-OP-7358 — rigid, totally path disconnected, not coherent. -/
theorem op7358 : Curated100Frontier7358 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notCoherent⟩

/-- TBE-OP-7660 — rigid, T₁, not coherent. -/
theorem op7660 : Curated100Frontier7660 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notCoherent⟩

/-- TBE-OP-7933 — rigid, totally path disconnected, not unique sequential limits. -/
theorem op7933 : Curated100Frontier7933 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notUS⟩

/-- TBE-OP-8536 — rigid, not coherent, not countable. -/
theorem op8536 : Curated100Frontier8536 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, CountableClosed.notCountable⟩

/-- TBE-OP-8577 — rigid, T₁, not unique sequential limits. -/
theorem op8577 : Curated100Frontier8577 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, inferInstance, ThirdRoot.notUS⟩

/-- TBE-OP-8890 — rigid, not coherent, not first countable. -/
theorem op8890 : Curated100Frontier8890 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent,
    ThirdRoot.not_firstCountableTopology⟩

/-- TBE-OP-8983 — rigid, not coherent, not second category. -/
theorem op8983 : Curated100Frontier8983 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, not_not_intro (Apex.meagre
    ThirdRoot.oldTree ThirdRoot.emb ThirdRoot.dense)⟩

/-- TBE-OP-9258 — rigid, not coherent, not Lindelöf. -/
theorem op9258 : Curated100Frontier9258 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, ThirdRoot.notLindelof⟩

/-- TBE-OP-9444 — rigid, not coherent, not hereditarily separable. -/
theorem op9444 : Curated100Frontier9444 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, fun h ↦
    ThirdRoot.not_separableSpace ((Homeomorph.separableSpace_iff (Homeomorph.Set.univ _)).mp (h.out
    univ))⟩

/-- TBE-OP-9502 — rigid, not coherent, not countable chain condition. -/
theorem op9502 : Curated100Frontier9502 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, Apex.notCCC ThirdRoot.oldTree
    ThirdRoot.emb⟩

/-- TBE-OP-9664 — rigid, not coherent, not separable. -/
theorem op9664 : Curated100Frontier9664 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, ThirdRoot.not_separableSpace⟩

/-- TBE-OP-10126 — rigid, not coherent, not core-compact. -/
theorem op10126 : Curated100Frontier10126 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, ThirdRoot.notCoreCompact⟩

/-- TBE-OP-10127 — rigid, not coherent, not hereditarily Lindelöf. -/
theorem op10127 : Curated100Frontier10127 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, fun _ ↦ ThirdRoot.notLindelof
    inferInstance⟩

/-- TBE-OP-10370 — rigid, not coherent, not weight at most $\mathfrak{c}$. -/
theorem op10370 : Curated100Frontier10370 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, ThirdRoot.notCoherent, Apex.notWeight
    ThirdRoot.oldTree ThirdRoot.emb RigidTree.continuum_lt_mk_alphabet⟩

/-- TBE-OP-10879 — rigid, not Baire, not coherent. -/
theorem op10879 : Curated100Frontier10879 :=
  ⟨ThirdRoot.X, inferInstance, inferInstance, Apex.notBaire ThirdRoot.oldTree ThirdRoot.emb,
    ThirdRoot.notCoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.RigidDispersion

end _Consolidated_006

-- Source: TbeOp6672/Stone.lean
section _Consolidated_007

/-!
# Further properties of the rigid extension of the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone

open FrontierMined RigidTreeAttachment

attribute [local instance] StoneCechNaturals.separableSpace

private theorem has_rigid : RigidSpace Stone := inferInstance

private theorem has_zeroDimensional : ZeroDimensionalSpace Stone := inferInstance

private theorem has_totallySeparated : TotallySeparatedSpace Stone := inferInstance

private theorem has_totallyDisconnected : TotallyDisconnectedSpace Stone :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Stone :=
  inferInstance

private theorem has_regular : RegularSpace Stone := by
  have := has_completelyRegular
  exact inferInstance

private theorem has_lindelof : LindelofSpace Stone :=
  inferInstance

private theorem has_normal : NormalSpace Stone := by
  have := has_regular
  have := has_lindelof
  exact inferInstance

private theorem has_paracompact : ParacompactSpace Stone := by
  have := has_regular
  have := has_lindelof
  exact paracompactSpace_of_regularSpace_of_lindelofSpace

private theorem has_fullyT4 : FullyT4Space Stone := by
  have := has_normal
  have := has_paracompact
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

private theorem has_t2 : T2Space Stone := inferInstance

private theorem has_t1 : T1Space Stone :=
  inferInstance

private theorem has_fullyNormal : FullyT4Space Stone ∧ T1Space Stone := by
  have := has_fullyT4
  have := has_t1
  exact fullyNormalSpace_of_fullyT4Space_of_t1Space

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Stone) := by
  intro h
  apply Stone.not_countablyTight
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem has_kcSpace : KCSpace Stone :=
  kcSpace_of_t2Space

private theorem has_kcSquare : KCSquare Stone :=
  kcSquare_of_t2Space

private theorem has_t0 : T0Space Stone :=
  rigid_t0Space

private theorem has_realcompact : RealcompactSpace Stone := by
  have := has_completelyRegular
  have := has_t0
  have := has_lindelof
  exact realcompactSpace_of_lindelofSpace

private theorem has_urysohn : T25Space Stone :=
  inferInstance

private theorem has_functionallyHausdorff : FunctionallyHausdorffSpace Stone :=
  inferInstance

private theorem has_dSpace : DSpace Stone := by
  have := has_t1
  exact dSpace_of_t1Space

private theorem has_wellFiltered : WellFilteredSpace Stone := by
  have := has_kcSpace
  exact wellFilteredSpace_of_kcSpace

private theorem has_uniqueSequentialLimits : UniqueSequentialLimitsSpace Stone := by
  have := has_kcSpace
  exact uniqueSequentialLimitsSpace_of_kcSpace

private theorem has_sober : SoberSpace Stone :=
  soberSpace_of_t2Space

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Stone) := by
  have := Stone.containsBetaNat
  exact CompactHausdorff.containsBetaNat_not_completelyNormal

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Stone) := by
  have := Stone.containsBetaNat
  exact CompactHausdorff.containsBetaNat_t2_not_seqCompact

private theorem has_coherent : CoherentSpace Stone := by
  have := has_kcSpace
  exact coherentSpace_of_kcSpace

private theorem has_totallyPathDisconnected : TotallyPathDisconnectedSpace Stone := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_semiregular : SemiregularSpace Stone := by
  have := has_regular
  exact inferInstance

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Stone) := by
  intro h
  apply no_completelyNormal
  exact inferInstance

private theorem no_locallyConnected : ¬(LocallyConnectedSpace Stone) := by
  intro h
  apply no_perfectlyNormal
  exact perfectlyNormalSpace_of_locallyConnected_zeroDimensional

private theorem no_scattered : ¬(ScatteredSpace Stone) := by
  have := Stone.containsBetaNat
  exact SizeTwoGapResolutions.not_scatteredSpace_of_containsBetaNat

private theorem no_discrete : ¬(DiscreteTopology Stone) := by
  intro h
  apply no_scattered
  exact inferInstance

private theorem no_locallyPathConnected : ¬(LocallyPathConnectedSpace Stone) := by
  intro h
  have := has_totallyPathDisconnected
  have := h
  apply no_discrete
  exact TotallyPathDisconnectedSpace.discreteTopology

private theorem has_countableDispersionSet : HasCountableDispersionSet Stone := by
  have := has_totallyDisconnected
  exact inferInstance

private theorem has_weightAtMostC : WeightAtMostContinuum Stone := by
  have := has_regular
  exact CompactHausdorff.separable_regular_weightAtMostContinuum

private theorem has_cardinalityAtMost2ToC : Cardinal.mk Stone ≤ 2 ^ Cardinal.continuum :=
  cardinalityAtMostTwoToContinuum_of_separable_t2

/-- TBE-OP-6726 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6726 : Curated100Frontier6726 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_zeroDimensional⟩

/-- TBE-OP-6730 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6730 : Curated100Frontier6730 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallySeparated⟩

/-- TBE-OP-6739 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6739 : Curated100Frontier6739 :=
  ⟨Stone, inferInstance, has_rigid, has_totallySeparated, Stone.not_countablyTight⟩

/-- TBE-OP-6783 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6783 : Curated100Frontier6783 :=
  ⟨Stone, inferInstance, has_rigid, has_zeroDimensional, Stone.not_countablyTight⟩

/-- TBE-OP-6787 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6787 : Curated100Frontier6787 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallyDisconnected⟩

/-- TBE-OP-6799 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6799 : Curated100Frontier6799 :=
  ⟨Stone, inferInstance, has_rigid, has_totallyDisconnected, Stone.not_countablyTight⟩

/-- TBE-OP-6890 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op6890 : Curated100Frontier6890 :=
  ⟨Stone, inferInstance, has_fullyNormal, has_rigid,
    no_hereditarilySeparable⟩

/-- TBE-OP-7059 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7059 : Curated100Frontier7059 :=
  ⟨Stone, inferInstance, has_completelyRegular, Stone.containsBetaNat, has_rigid⟩

/-- TBE-OP-7063 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7063 : Curated100Frontier7063 :=
  ⟨Stone, inferInstance, has_kcSpace, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7065 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7065 : Curated100Frontier7065 :=
  ⟨Stone, inferInstance, has_kcSquare, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7069 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7069 : Curated100Frontier7069 :=
  ⟨Stone, inferInstance, has_rigid, has_t2, Stone.not_countablyTight⟩

/-- TBE-OP-7073 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7073 : Curated100Frontier7073 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, no_hereditarilySeparable⟩

/-- TBE-OP-7076 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7076 : Curated100Frontier7076 :=
  ⟨Stone, inferInstance, has_rigid, has_urysohn, Stone.not_countablyTight⟩

/-- TBE-OP-7084 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7084 : Curated100Frontier7084 :=
  ⟨Stone, inferInstance, has_functionallyHausdorff, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7087 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7087 : Curated100Frontier7087 :=
  ⟨Stone, inferInstance, has_regular, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7089 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7089 : Curated100Frontier7089 :=
  ⟨Stone, inferInstance, has_completelyRegular, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7120 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7120 : Curated100Frontier7120 :=
  ⟨Stone, inferInstance, has_dSpace, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7129 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7129 : Curated100Frontier7129 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_fullyNormal, has_rigid⟩

/-- TBE-OP-7130 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7130 : Curated100Frontier7130 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_realcompact, has_rigid⟩

/-- TBE-OP-7131 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7131 : Curated100Frontier7131 :=
  ⟨Stone, inferInstance, has_rigid, has_t1, Stone.not_countablyTight⟩

/-- TBE-OP-7132 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7132 : Curated100Frontier7132 :=
  ⟨Stone, inferInstance, has_rigid, has_wellFiltered, Stone.not_countablyTight⟩

/-- TBE-OP-7142 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7142 : Curated100Frontier7142 :=
  ⟨Stone, inferInstance, has_rigid, has_uniqueSequentialLimits, Stone.not_countablyTight⟩

/-- TBE-OP-7143 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7143 : Curated100Frontier7143 :=
  ⟨Stone, inferInstance, has_rigid, has_sober, Stone.not_countablyTight⟩

/-- TBE-OP-7149 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7149 : Curated100Frontier7149 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_regular, has_rigid⟩

/-- TBE-OP-7154 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7154 : Curated100Frontier7154 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_functionallyHausdorff, has_rigid⟩

/-- TBE-OP-7166 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7166 : Curated100Frontier7166 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_urysohn⟩

/-- TBE-OP-7195 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7195 : Curated100Frontier7195 :=
  ⟨Stone, inferInstance, has_fullyNormal, has_rigid,
    Stone.not_countablyTight⟩

/-- TBE-OP-7196 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7196 : Curated100Frontier7196 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7279 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7279 : Curated100Frontier7279 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_t2⟩

/-- TBE-OP-7417 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7417 : Curated100Frontier7417 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_kcSquare, has_rigid⟩

/-- TBE-OP-7534 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7534 : Curated100Frontier7534 :=
  ⟨Stone, inferInstance, has_realcompact, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7541 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7541 : Curated100Frontier7541 :=
  ⟨Stone, inferInstance, has_fullyNormal, has_rigid, no_completelyNormal⟩

/-- TBE-OP-7550 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7550 : Curated100Frontier7550 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_kcSpace, has_rigid⟩

/-- TBE-OP-7605 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7605 : Curated100Frontier7605 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_sequentiallyCompact⟩

/-- TBE-OP-7609 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7609 : Curated100Frontier7609 :=
  ⟨Stone, inferInstance, has_coherent, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-7680 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7680 : Curated100Frontier7680 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_totallyPathDisconnected⟩

/-- TBE-OP-7716 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7716 : Curated100Frontier7716 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_t1⟩

/-- TBE-OP-7735 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7735 : Curated100Frontier7735 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_uniqueSequentialLimits⟩

/-- TBE-OP-7780 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7780 : Curated100Frontier7780 :=
  ⟨Stone, inferInstance, has_rigid, has_semiregular, Stone.not_countablyTight⟩

/-- TBE-OP-7810 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7810 : Curated100Frontier7810 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_locallyConnected⟩

/-- TBE-OP-7829 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7829 : Curated100Frontier7829 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_dSpace, has_rigid⟩

/-- TBE-OP-7855 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7855 : Curated100Frontier7855 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_wellFiltered⟩

/-- TBE-OP-7871 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7871 : Curated100Frontier7871 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_sober⟩

/-- TBE-OP-7921 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op7921 : Curated100Frontier7921 :=
  ⟨Stone, inferInstance, has_rigid, Stone.not_countablyTight, no_locallyPathConnected⟩

/-- TBE-OP-8047 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8047 : Curated100Frontier8047 :=
  ⟨Stone, inferInstance, has_rigid, has_totallyPathDisconnected, Stone.not_countablyTight⟩

/-- TBE-OP-8137 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8137 : Curated100Frontier8137 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_sequentiallyCompact⟩

/-- TBE-OP-8551 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8551 : Curated100Frontier8551 :=
  ⟨Stone, inferInstance, has_coherent, Stone.containsBetaNat, has_rigid⟩

/-- TBE-OP-8623 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8623 : Curated100Frontier8623 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_countableDispersionSet, has_rigid⟩

/-- TBE-OP-8637 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8637 : Curated100Frontier8637 :=
  ⟨Stone, inferInstance, has_countableDispersionSet, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-8796 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8796 : Curated100Frontier8796 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_locallyPathConnected⟩

/-- TBE-OP-8855 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8855 : Curated100Frontier8855 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_semiregular⟩

/-- TBE-OP-8874 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op8874 : Curated100Frontier8874 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, no_locallyConnected⟩

/-- TBE-OP-9236 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9236 : Curated100Frontier9236 :=
  ⟨Stone, inferInstance, Stone.containsBetaNat, has_rigid, has_weightAtMostC⟩

/-- TBE-OP-9586 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9586 : Curated100Frontier9586 :=
  ⟨Stone, inferInstance, has_rigid, has_weightAtMostC, Stone.not_countablyTight⟩

/-- TBE-OP-9677 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9677 : Curated100Frontier9677 :=
  ⟨Stone, inferInstance, has_cardinalityAtMost2ToC, has_rigid, Stone.not_countablyTight⟩

/-- TBE-OP-9838 follows from the rigid extension of the Stone–Čech compactification. -/
theorem op9838 : Curated100Frontier9838 :=
  ⟨Stone, inferInstance, has_cardinalityAtMost2ToC, Stone.containsBetaNat, has_rigid⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6672.Stone

end

end _Consolidated_007

-- Source: TbeOp6700/BetaFacts.lean
section _Consolidated_008

/-!
# Further properties of the wedge over the space of ultrafilters on ℕ

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Beta := inferInstance

private theorem has_biconnected : BiconnectedSpace Beta :=
  inferInstance

private theorem has_containsBetaNat : ContainsBetaNat Beta := inferInstance

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Beta) :=
  SizeTwoGapResolutions.not_hereditarilyLindelofSpace_of_containsBetaNat

private theorem no_countable : ¬(Countable Beta) := by
  intro h
  apply no_hereditarilyLindelof
  exact hereditarilyLindelofSpace_of_countable

private theorem no_cardinalityAtMostC : ¬(Cardinal.mk Beta ≤ Cardinal.continuum) :=
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Beta < Cardinal.continuum) := by
  intro h
  apply no_cardinalityAtMostC
  exact CompactHausdorff.cardinalityLessThanContinuum_le h

private theorem no_secondCountable : ¬(SecondCountableTopology Beta) := by
  intro h
  apply no_hereditarilyLindelof
  exact inferInstance

private theorem no_countableTightness : ¬(CountablyTightSpace Beta) :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem no_radial : ¬(RadialSpace Beta) :=
  containsBetaNat_not_radialSpace

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Beta) := by
  intro h
  apply no_radial
  exact CompactHausdorff.frechetUrysohn_radial

private theorem no_firstCountable : ¬(FirstCountableTopology Beta) := by
  intro h
  apply no_frechetUrysohn
  exact inferInstance

private theorem no_sequential : ¬(SequentialSpace Beta) := by
  intro h
  apply no_countableTightness
  exact CompactHausdorff.sequential_countablyTight

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase Beta) := by
  intro h
  apply no_firstCountable
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Beta) := by
  intro h
  apply no_countableTightness
  exact CompactHausdorff.hereditarilySeparable_countablyTight

private theorem has_t1 : T1Space Beta := inferInstance

/-- TBE-OP-7020 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7020 : Curated100Frontier7020 :=
  ⟨Beta, inferInstance, has_biconnected, no_countable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7114 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7114 : Curated100Frontier7114 :=
  ⟨Beta, inferInstance, has_biconnected, no_cardinalityLessThanC, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7225 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7225 : Curated100Frontier7225 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_secondCountable⟩

/-- TBE-OP-7296 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7296 : Curated100Frontier7296 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_countableTightness,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7375 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7375 : Curated100Frontier7375 :=
  ⟨Beta, inferInstance, has_biconnected, no_firstCountable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7402 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7402 : Curated100Frontier7402 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_countable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7404 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7404 : Curated100Frontier7404 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_secondCountable⟩

/-- TBE-OP-7438 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7438 : Curated100Frontier7438 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_sequential⟩

/-- TBE-OP-7483 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7483 : Curated100Frontier7483 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7501 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7501 : Curated100Frontier7501 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_hereditarilyLindelof⟩

/-- TBE-OP-7522 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7522 : Curated100Frontier7522 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_frechetUrysohn⟩

/-- TBE-OP-7556 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7556 : Curated100Frontier7556 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_radial⟩

/-- TBE-OP-7561 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7561 : Curated100Frontier7561 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-7567 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7567 : Curated100Frontier7567 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_cardinalityLessThanC,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7571 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7571 : Curated100Frontier7571 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, no_firstCountable, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7577 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7577 : Curated100Frontier7577 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty, no_frechetUrysohn⟩

/-- TBE-OP-7583 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7583 : Curated100Frontier7583 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_hereditarilySeparable⟩

/-- TBE-OP-7585 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7585 : Curated100Frontier7585 :=
  ⟨Beta, inferInstance, has_hasDispersionPoint, Beta.not_fixedPointProperty,
    no_hereditarilyLindelof⟩

/-- TBE-OP-7651 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7651 : Curated100Frontier7651 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_hereditarilySeparable⟩

/-- TBE-OP-7699 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7699 : Curated100Frontier7699 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_sequential⟩

/-- TBE-OP-7713 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7713 : Curated100Frontier7713 :=
  ⟨Beta, inferInstance, has_biconnected, no_countableTightness, Beta.not_fixedPointProperty⟩

/-- TBE-OP-7758 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7758 : Curated100Frontier7758 :=
  ⟨Beta, inferInstance, has_containsBetaNat, has_hasDispersionPoint,
    Beta.not_fixedPointProperty⟩

/-- TBE-OP-7851 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7851 : Curated100Frontier7851 :=
  ⟨Beta, inferInstance, has_biconnected, Beta.not_fixedPointProperty, no_radial⟩

/-- TBE-OP-7936 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op7936 : Curated100Frontier7936 :=
  ⟨Beta, inferInstance, has_biconnected, has_containsBetaNat, has_t1⟩

/-- TBE-OP-8161 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op8161 : Curated100Frontier8161 :=
  ⟨Beta, inferInstance, has_biconnected, has_containsBetaNat, Beta.not_fixedPointProperty⟩

/-- TBE-OP-8414 follows from the wedge over the space of ultrafilters on ℕ. -/
theorem op8414 : Curated100Frontier8414 :=
  ⟨Beta, inferInstance, has_containsBetaNat, has_hasDispersionPoint, has_t1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.BetaFacts

end

end _Consolidated_008

-- Source: TbeOp6700/LargeFacts.lean
section _Consolidated_009

/-!
# Further properties of the wedge with a large discrete family of petals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts

open FrontierMined ListWedge

private theorem has_hasDispersionPoint : HasDispersionPoint Large := inferInstance

private theorem has_biconnected : BiconnectedSpace Large :=
  inferInstance

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Large) := by
  intro h
  apply Large.not_lindelofSpace
  exact inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace Large ∧ WeaklyLocallyCompactSpace
    Large) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem has_t1 : T1Space Large := inferInstance

private theorem has_t0 : T0Space Large :=
  inferInstance

private theorem no_weightAtMostC : ¬(WeightAtMostContinuum Large) := by
  intro h
  have := has_t0
  apply Large.not_cardinalityAtMostTwoToContinuum
  exact CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum

/-- TBE-OP-6963 follows from the wedge with a large discrete family of petals. -/
theorem op6963 : Curated100Frontier6963 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_sigmaCompact⟩

/-- TBE-OP-7034 follows from the wedge with a large discrete family of petals. -/
theorem op7034 : Curated100Frontier7034 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_sigmaLocallyCompact⟩

/-- TBE-OP-7420 follows from the wedge with a large discrete family of petals. -/
theorem op7420 : Curated100Frontier7420 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty,
    Large.not_lindelofSpace⟩

/-- TBE-OP-7544 follows from the wedge with a large discrete family of petals. -/
theorem op7544 : Curated100Frontier7544 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, Large.not_lindelofSpace⟩

/-- TBE-OP-7566 follows from the wedge with a large discrete family of petals. -/
theorem op7566 : Curated100Frontier7566 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_cardinalityAtMostTwoToContinuum,
    Large.not_fixedPointProperty⟩

/-- TBE-OP-7576 follows from the wedge with a large discrete family of petals. -/
theorem op7576 : Curated100Frontier7576 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty, no_sigmaCompact⟩

/-- TBE-OP-7733 follows from the wedge with a large discrete family of petals. -/
theorem op7733 : Curated100Frontier7733 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-7743 follows from the wedge with a large discrete family of petals. -/
theorem op7743 : Curated100Frontier7743 :=
  ⟨Large, inferInstance, has_hasDispersionPoint, Large.not_fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-7986 follows from the wedge with a large discrete family of petals. -/
theorem op7986 : Curated100Frontier7986 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_fixedPointProperty, no_weightAtMostC⟩

/-- TBE-OP-8012 follows from the wedge with a large discrete family of petals. -/
theorem op8012 : Curated100Frontier8012 :=
  ⟨Large, inferInstance, has_biconnected, Large.not_cardinalityAtMostTwoToContinuum,
    Large.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.LargeFacts

end

end _Consolidated_009
