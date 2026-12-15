/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Connected.LocallyPathConnected
public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CoreProductTransfers
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ClubFan
public import TopologyByExample.Spaces.CountableUltrafilterGroup
public import TopologyByExample.Spaces.KInterval
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.StationaryStaircase
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcTransfers
public import TopologyByExample.Theorems.BiconnectedStrong
public import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWNormal
public import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CoherentOpenUnion
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactGroupCcc
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CompatibleGroupSeparation
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ContinuumSequentialFanWeight
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableT1Metacompact
import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.CuratedPruningPass3
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtension
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DoubleJones
public import TopologyByExample.Theorems.Dowker
public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.Effros
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FewerThanContinuum
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormalSeparable
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.IndependentLinkedMatrix
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KappaDowker.Basic
public import TopologyByExample.Theorems.KappaDowker.Cardinals
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LinkedFilterRecursion
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Basic
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.Morita.Balogh.Setup
public import TopologyByExample.Theorems.Morita.BingH
public import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
public import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.NagataSmirnov
public import TopologyByExample.Theorems.NewHelperBaseMainClosures
public import TopologyByExample.Theorems.NoetherianParacompact
public import TopologyByExample.Theorems.OnePointWithTop
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.ProdLex
public import TopologyByExample.Theorems.PropertyCombinations
public import TopologyByExample.Theorems.PrueferPart01
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationQuotient
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SeqCompactProduct
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.SlitCompletion
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StationaryGraphTail
public import TopologyByExample.Theorems.StationaryGraphTopology
public import TopologyByExample.Theorems.StationaryOrdinal
public import TopologyByExample.Theorems.StoneCechConstruction
public import TopologyByExample.Theorems.StoneCechZeroSetConstruction
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedBiconnected
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.WithTopology
public import TopologyByExample.Theorems.ZeroSetCompactness
public import TopologyByExample.Theorems.ZeroSets

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart03`

Consolidated from 11 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CuratedWitnesses/RigidCardinalTreeDensePointExtension.lean
section _Consolidated_001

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

end _Consolidated_001

-- Source: ExploitAudit/CuratedRefutedByImplications.lean
section _Consolidated_002

/-!
# Curated frontier rows refuted by implication theorems

Each row below asks for a space with listed properties that the library's implication theorems
already exclude.

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications

open TopologyByExample.OpenProblems.FrontierMined

theorem deny7224Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologyByExample.CountablyTightSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧
    s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum h4
theorem deny7224Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
theorem deny7224Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2
theorem deny7224Rule3 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
theorem deny7224Rule4 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
theorem deny7224Rule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn
theorem deny7224Rule6 (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
theorem deny7224 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologyByExample.CorsonCompactSpace
    X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    False := by
  have h3 : CompactSpace X := (@deny7224Rule1 X t h1)
  have h4 : T2Space X := (@deny7224Rule2 X t h1)
  have h5 : FrechetUrysohnSpace X := (@deny7224Rule5 X t h1)
  have h6 : SequentialSpace X := (@deny7224Rule4 X t h5)
  have h7 : TopologyByExample.CountablyTightSpace X := (@deny7224Rule3 X t h6)
  have h8 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := (@deny7224Rule6 X t h3 h0)
  exact h2 (@deny7224Rule0 X t h3 h4 h7 h8)

/-- TBE-OP-7224: refuted by implication theorems of the library. -/
theorem op7224 : ¬ Curated100Frontier7224 := by
  rintro ⟨X, t, h⟩
  exact deny7224 X h.1 h.2.1 h.2.2

theorem deny7227Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
theorem deny7227Rule1 (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
theorem deny7227 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologyByExample.CorsonCompactSpace
    X) (h2 : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
    S.Countable)) :
    False := by
  have h3 : ¬(CompactSpace X) := (fun hx ↦ h2 (@deny7227Rule1 X t hx h0))
  exact h3 (@deny7227Rule0 X t h1)

/-- TBE-OP-7227: refuted by implication theorems of the library. -/
theorem op7227 : ¬ Curated100Frontier7227 := by
  rintro ⟨X, t, h⟩
  exact deny7227 X h.1 h.2.1 h.2.2

theorem deny7460Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologyByExample.CountablyTightSpace X] (h4 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧
    s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    TopologyByExample.WeightAtMostContinuum X :=
    TopologyByExample.CompactHausdorff.compact_t2_countablyTight_ccc_weightAtMostContinuum h4
theorem deny7460Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
theorem deny7460Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    T2Space X :=
    TopologyByExample.CompactHausdorff.corsonCompact_t2
theorem deny7460Rule3 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
theorem deny7460Rule4 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
theorem deny7460Rule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_frechetUrysohn
theorem deny7460Rule6 (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
theorem deny7460Rule7 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X]
    [TopologyByExample.WeightAtMostContinuum X] :
    Cardinal.mk X ≤ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.corsonCompact_weightAtMostContinuum_cardAtMostContinuum
@[nolint unusedArguments]
theorem deny7460Rule8 (X : Type u) [TopologicalSpace X] (h1 : Cardinal.mk X ≤ Cardinal.continuum) :
    Cardinal.mk X ≤ 2 ^ Cardinal.continuum :=
    TopologyByExample.CompactHausdorff.cardinalityAtMostContinuum_le_two_to_c h1
theorem deny7460 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : TopologyByExample.CorsonCompactSpace
    X) (h2 : ¬(Cardinal.mk X ≤ 2 ^ Cardinal.continuum)) :
    False := by
  have h3 : CompactSpace X := (@deny7460Rule1 X t h1)
  have h4 : T2Space X := (@deny7460Rule2 X t h1)
  have h5 : FrechetUrysohnSpace X := (@deny7460Rule5 X t h1)
  have h6 : SequentialSpace X := (@deny7460Rule4 X t h5)
  have h7 : TopologyByExample.CountablyTightSpace X := (@deny7460Rule3 X t h6)
  have h8 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := (@deny7460Rule6 X t h3 h0)
  have h9 : ¬(Cardinal.mk X ≤ Cardinal.continuum) := (fun hx ↦ h2 (@deny7460Rule8 X t hx))
  have h10 : ¬(TopologyByExample.WeightAtMostContinuum X) := (fun hx ↦ h9 (@deny7460Rule7 X t h1
      hx))
  exact h10 (@deny7460Rule0 X t h3 h4 h7 h8)

/-- TBE-OP-7460: refuted by implication theorems of the library. -/
theorem op7460 : ¬ Curated100Frontier7460 := by
  rintro ⟨X, t, h⟩
  exact deny7460 X h.1 h.2.1 h.2.2

theorem deny8585Rule0 (X : Type u) [TopologicalSpace X] [CompactSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.compact_admitsGroup_implies_ccc
theorem deny8585 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : CompactSpace X) (h2 : ¬(∀ S : Set
    (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)) :
    False := by
  exact h2 (@deny8585Rule0 X t h1 h0)

/-- TBE-OP-8585: refuted by implication theorems of the library. -/
theorem op8585 : ¬ Curated100Frontier8585 := by
  rintro ⟨X, t, h⟩
  exact deny8585 X h.1 h.2.1 h.2.2

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedRefutedByImplications

end
end _Consolidated_002

-- Source: ExploitAudit/CuratedUltrafilterDiscreteExt.lean
section _Consolidated_003

/-!
# Curated frontier rows witnessed by Ultrafilter discrete extension by ω₁

Each row below asks for a space with three listed properties; the space
`TopologyByExample.UltrafilterDiscreteExtension` has them, by its recorded properties and the
library's implication theorems.

Found by the leaderboard-exploit audit: the row was already witnessed by a space of the library.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10598Rule0 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive10598 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.HomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : T1Space X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (PreirreducibleSpace X) ∧
    (¬(LindelofSpace X)) := by
  have h5 : PreirreducibleSpace X := (@derive10598Rule0 X t h4 h3 h0)
  exact ⟨h1, h5, h2⟩

/-- TBE-OP-10598: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op10598 : Curated100Frontier10598 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive10598 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.homogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.t1Space⟩

theorem derive10675Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X]
    [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive10675 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.HomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologyByExample.StronglyConnectedSpace X) ∧
    (¬(LindelofSpace X)) := by
  have h4 : TopologyByExample.StronglyConnectedSpace X := (@derive10675Rule0 X t h0 h3)
  exact ⟨h1, h4, h2⟩

/-- TBE-OP-10675: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op10675 : Curated100Frontier10675 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive10675 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.homogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace⟩

theorem derive10713Rule0 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive10713Rule1 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
theorem derive10713 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.HomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : T1Space X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (PreirreducibleSpace X) ∧
    (¬(HereditarilyLindelofSpace X)) := by
  have h5 : PreirreducibleSpace X := (@derive10713Rule0 X t h4 h3 h0)
  have h6 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h2 (@derive10713Rule1 X t hx))
  exact ⟨h1, h5, h6⟩

/-- TBE-OP-10713: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op10713 : Curated100Frontier10713 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive10713 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.homogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.t1Space⟩

theorem derive7135Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.StronglyConnectedSpace
    X] [CompletelyRegularSpace X] :
    IndiscreteTopology X :=
    TopologyByExample.indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace
theorem derive7135Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X]
    [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive7135Rule2 (X : Type u) [TopologicalSpace X] [IndiscreteTopology X] :
    CompactSpace X :=
    inferInstance
theorem derive7135Rule3 (X : Type u) [TopologicalSpace X] [CompactSpace X] :
    SigmaCompactSpace X :=
    inferInstance
theorem derive7135Rule4 (X : Type u) [TopologicalSpace X] [SigmaCompactSpace X] :
    LindelofSpace X :=
    inferInstance
theorem derive7135 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h5 : TopologyByExample.StronglyConnectedSpace X := (@derive7135Rule1 X t h0 h3)
  have h6 : ¬(SigmaCompactSpace X) := (fun hx ↦ h2 (@derive7135Rule4 X t hx))
  have h7 : ¬(CompactSpace X) := (fun hx ↦ h6 (@derive7135Rule3 X t hx))
  have h8 : ¬(IndiscreteTopology X) := (fun hx ↦ h7 (@derive7135Rule2 X t hx))
  have h9 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h8 (@derive7135Rule0 X t h5 hx))
  exact ⟨h1, h4, h9⟩

/-- TBE-OP-7135: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7135 : Curated100Frontier7135 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7135 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩

theorem derive7141Rule0 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    R1Space X :=
    inferInstance
theorem derive7141Rule1 (X : Type u) [TopologicalSpace X] [R1Space X] [T0Space X] :
    T2Space X :=
    TopologyByExample.t2_of_r1_t0
theorem derive7141Rule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X]
    [TopologyByExample.CountableDenseHomogeneousSpace X] :
    T0Space X :=
    TopologyByExample.separable_cdh_t0Space
theorem derive7141 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : TopologicalSpace.SeparableSpace X)
    (h2 : ¬(T2Space X)) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(RegularSpace X)) := by
  have h3 : T0Space X := (@derive7141Rule2 X t h1 h0)
  have h4 : ¬(R1Space X) := (fun hx ↦ h2 (@derive7141Rule1 X t hx h3))
  have h5 : ¬(RegularSpace X) := (fun hx ↦ h4 (@derive7141Rule0 X t hx))
  exact ⟨h0, h1, h5⟩

/-- TBE-OP-7141: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7141 : Curated100Frontier7141 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7141 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_t2Space⟩

theorem derive7213Rule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    T2Space X :=
    inferInstance
theorem derive7213 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : TopologicalSpace.SeparableSpace X)
    (h2 : ¬(T2Space X)) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologicalSpace.MetrizableSpace X)) := by
  have h3 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h2 (@derive7213Rule0 X t hx))
  exact ⟨h0, h1, h3⟩

/-- TBE-OP-7213: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7213 : Curated100Frontier7213 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7213 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_t2Space⟩

theorem derive7220Rule0 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧
    T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1
theorem derive7220Rule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X]
    [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
theorem derive7220 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : ¬(LindelofSpace X)) (h2 :
    TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X)) := by
  have h3 : ¬(TopologyByExample.FullyT4Space X) := (fun hx ↦ h1 (@derive7220Rule1 X t h2 hx))
  have h4 : ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) := (fun hx ↦ h3 (@derive7220Rule0 X t
      hx))
  exact ⟨h0, h2, h4⟩

/-- TBE-OP-7220: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7220 : Curated100Frontier7220 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7220 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩

theorem derive7226Rule0 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive7226Rule1 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X]
    [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
theorem derive7226Rule2 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive7226Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_hereditarilyConnected_biconnected
@[nolint unusedArguments]
theorem derive7226Rule4 (X : Type u) [TopologicalSpace X] [Finite X] :
    Countable X :=
    inferInstance
theorem derive7226Rule5 (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
theorem derive7226 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : TopologicalSpace.SeparableSpace X) (h5 : T1Space X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) := by
  have h6 : PreirreducibleSpace X := (@derive7226Rule2 X t h5 h3 h0)
  have h7 : ¬(Countable X) := (fun hx ↦ h2 (@derive7226Rule5 X t hx))
  have h8 : ¬(Finite X) := (fun hx ↦ h7 (@derive7226Rule4 X t hx))
  have h9 : ¬(TopologyByExample.HereditarilyConnectedSpace X) := (fun hx ↦ h8 (@derive7226Rule3 X t
      hx h0))
  have h10 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h9 (@derive7226Rule1 X t h6 hx))
  have h11 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h10 (@derive7226Rule0 X t hx))
  exact ⟨h1, h4, h11⟩

/-- TBE-OP-7226: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7226 : Curated100Frontier7226 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7226 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.t1Space⟩

theorem derive7393Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive7393Rule1 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
theorem derive7393 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : TopologicalSpace.SeparableSpace X)
    (h2 : ¬(T2Space X)) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.FunctionallyHausdorffSpace X)) := by
  have h3 : ¬(T25Space X) := (fun hx ↦ h2 (@derive7393Rule1 X t hx))
  have h4 : ¬(TopologyByExample.FunctionallyHausdorffSpace X) := (fun hx ↦ h3 (@derive7393Rule0 X t
      hx))
  exact ⟨h0, h1, h4⟩

/-- TBE-OP-7393: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7393 : Curated100Frontier7393 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7393 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_t2Space⟩

theorem derive7401Rule0 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
theorem derive7401 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : TopologicalSpace.SeparableSpace X)
    (h2 : ¬(T2Space X)) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(T25Space X)) := by
  have h3 : ¬(T25Space X) := (fun hx ↦ h2 (@derive7401Rule0 X t hx))
  exact ⟨h0, h1, h3⟩

/-- TBE-OP-7401: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7401 : Curated100Frontier7401 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7401 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_t2Space⟩


theorem derive7406 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : TopologicalSpace.SeparableSpace X)
    (h2 : ¬(T2Space X)) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(T2Space X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-7406: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7406 : Curated100Frontier7406 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7406 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_t2Space⟩

theorem derive7592Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    T2Space X :=
    inferInstance
theorem derive7592 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : TopologicalSpace.SeparableSpace X)
    (h2 : ¬(T2Space X)) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.RealcompactSpace X)) := by
  have h3 : ¬(TopologyByExample.RealcompactSpace X) := (fun hx ↦ h2 (@derive7592Rule0 X t hx))
  exact ⟨h0, h1, h3⟩

/-- TBE-OP-7592: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7592 : Curated100Frontier7592 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7592 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_t2Space⟩

theorem derive7632Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive7632Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive7632Rule2 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
theorem derive7632 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : TopologicalSpace.SeparableSpace X)
    (h2 : ¬(T2Space X)) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.SubmetrizableSpace X)) := by
  have h3 : ¬(T25Space X) := (fun hx ↦ h2 (@derive7632Rule2 X t hx))
  have h4 : ¬(TopologyByExample.FunctionallyHausdorffSpace X) := (fun hx ↦ h3 (@derive7632Rule1 X t
      hx))
  have h5 : ¬(TopologyByExample.SubmetrizableSpace X) := (fun hx ↦ h4 (@derive7632Rule0 X t hx))
  exact ⟨h0, h1, h5⟩

/-- TBE-OP-7632: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7632 : Curated100Frontier7632 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7632 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_t2Space⟩

theorem derive7977Rule0 (X : Type u) [TopologicalSpace X] (h1 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen
    s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
    [TopologyByExample.SigmaLocallyFiniteBase X] :
    SecondCountableTopology X :=
    TopologyByExample.secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h1
theorem derive7977Rule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
theorem derive7977Rule2 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    HereditarilyLindelofSpace X :=
    inferInstance
theorem derive7977Rule3 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
theorem derive7977 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : ¬(LindelofSpace X)) (h2 :
    TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.SigmaLocallyFiniteBase X)) := by
  have h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := (@derive7977Rule1 X t h2)
  have h4 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h1 (@derive7977Rule3 X t hx))
  have h5 : ¬(SecondCountableTopology X) := (fun hx ↦ h4 (@derive7977Rule2 X t hx))
  have h6 : ¬(TopologyByExample.SigmaLocallyFiniteBase X) := (fun hx ↦ h5 (@derive7977Rule0 X t h3
      hx))
  exact ⟨h0, h2, h6⟩

/-- TBE-OP-7977: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op7977 : Curated100Frontier7977 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive7977 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩

theorem derive8154Rule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X]
    [TopologyByExample.FullyT4Space X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_fullyT4Space
theorem derive8154 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : ¬(LindelofSpace X)) (h2 :
    TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.FullyT4Space X)) := by
  have h3 : ¬(TopologyByExample.FullyT4Space X) := (fun hx ↦ h1 (@derive8154Rule0 X t h2 hx))
  exact ⟨h0, h2, h3⟩

/-- TBE-OP-8154: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op8154 : Curated100Frontier8154 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive8154 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩

theorem derive8254Rule0 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X] [T1Space X]
    [TopologyByExample.SoberSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_hyperconnected_t1_sober
theorem derive8254Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive8254Rule2 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup
theorem derive8254Rule3 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X]
    [TopologyByExample.CountableDenseHomogeneousSpace X]
    [TopologyByExample.AbelianHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.separable_cdh_abelian_countable
theorem derive8254Rule4 (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
theorem derive8254 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : TopologicalSpace.SeparableSpace X) (h5 : T1Space X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.SoberSpace X)) := by
  have h6 : PreirreducibleSpace X := (@derive8254Rule1 X t h5 h3 h0)
  have h7 : ¬(Countable X) := (fun hx ↦ h2 (@derive8254Rule4 X t hx))
  have h8 : ¬(TopologyByExample.AbelianHomeomorphismGroup X) := (fun hx ↦ h7 (@derive8254Rule3 X t
      h4 h1 hx))
  have h9 : ¬(Subsingleton X) := (fun hx ↦ h8 (@derive8254Rule2 X t hx))
  have h10 : ¬(TopologyByExample.SoberSpace X) := (fun hx ↦ h9 (@derive8254Rule0 X t h6 h5 hx))
  exact ⟨h1, h4, h10⟩

/-- TBE-OP-8254: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op8254 : Curated100Frontier8254 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive8254 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.t1Space⟩

theorem derive8357Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilyParacompactSpace X] [PreirreducibleSpace X] :
    TopologicalSpace.NoetherianSpace X :=
    TopologyByExample.noetherianSpace_of_hereditarilyParacompactSpace_of_preirreducibleSpace
theorem derive8357Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive8357Rule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.NoetherianSpace X] :
    HereditarilyLindelofSpace X :=
    TopologyByExample.SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian
theorem derive8357Rule3 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
theorem derive8357 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : TopologicalSpace.SeparableSpace X) (h5 : T1Space X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.HereditarilyParacompactSpace X)) := by
  have h6 : PreirreducibleSpace X := (@derive8357Rule1 X t h5 h3 h0)
  have h7 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h2 (@derive8357Rule3 X t hx))
  have h8 : ¬(TopologicalSpace.NoetherianSpace X) := (fun hx ↦ h7 (@derive8357Rule2 X t hx))
  have h9 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h8 (@derive8357Rule0 X
      t hx h6))
  exact ⟨h1, h4, h9⟩

/-- TBE-OP-8357: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op8357 : Curated100Frontier8357 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive8357 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.t1Space⟩

theorem derive8406Rule0 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] (h2 : ∀ S : Set (Set
    X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_paracompactSpace_of_ccc h2
theorem derive8406Rule1 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    TopologyByExample.countableChainCondition_of_separableSpace
theorem derive8406 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : ¬(LindelofSpace X)) (h2 :
    TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(ParacompactSpace X)) := by
  have h3 : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := (@derive8406Rule1 X t h2)
  have h4 : ¬(ParacompactSpace X) := (fun hx ↦ h1 (@derive8406Rule0 X t hx h3))
  exact ⟨h0, h2, h4⟩

/-- TBE-OP-8406: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op8406 : Curated100Frontier8406 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive8406 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩

theorem derive8856Rule0 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X]
    [LocallyConnectedSpace X] [T1Space X] [TopologyByExample.BiconnectedSpace X] :
    Subsingleton X :=
    TopologyByExample.subsingleton_of_firstCountable_locallyConnected_t1_biconnected
theorem derive8856Rule1 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup
theorem derive8856Rule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X]
    [TopologyByExample.CountableDenseHomogeneousSpace X]
    [TopologyByExample.AbelianHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.separable_cdh_abelian_countable
theorem derive8856Rule3 (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
theorem derive8856 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : TopologicalSpace.SeparableSpace X) (h5 : T1Space X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(FirstCountableTopology X)) := by
  have h6 : ¬(Countable X) := (fun hx ↦ h2 (@derive8856Rule3 X t hx))
  have h7 : ¬(TopologyByExample.AbelianHomeomorphismGroup X) := (fun hx ↦ h6 (@derive8856Rule2 X t
      h4 h1 hx))
  have h8 : ¬(Subsingleton X) := (fun hx ↦ h7 (@derive8856Rule1 X t hx))
  have h9 : ¬(FirstCountableTopology X) := (fun hx ↦ h8 (@derive8856Rule0 X t hx h3 h5 h0))
  exact ⟨h1, h4, h9⟩

/-- TBE-OP-8856: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op8856 : Curated100Frontier8856 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive8856 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.t1Space⟩

theorem derive8914Rule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X]
    [TopologyByExample.MetacompactSpace X] :
    LindelofSpace X :=
    TopologyByExample.lindelofSpace_of_separableSpace_of_metacompactSpace
theorem derive8914 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : ¬(LindelofSpace X)) (h2 :
    TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.MetacompactSpace X)) := by
  have h3 : ¬(TopologyByExample.MetacompactSpace X) := (fun hx ↦ h1 (@derive8914Rule0 X t h2 hx))
  exact ⟨h0, h2, h3⟩

/-- TBE-OP-8914: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op8914 : Curated100Frontier8914 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive8914 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩


theorem derive9061 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : ¬(LindelofSpace X)) (h2 :
    TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(LindelofSpace X)) := by
  exact ⟨h0, h2, h1⟩

/-- TBE-OP-9061: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op9061 : Curated100Frontier9061 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive9061 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩

theorem derive9328Rule0 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.SemiregularSpace X] :
    TopologyByExample.SemiHausdorffSpace X :=
    TopologyByExample.SemiHausdorffSpace.of_semiregular
theorem derive9328Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SemiHausdorffSpace X]
    (h2 : ¬(Subsingleton X)) :
    ¬(PreirreducibleSpace X) :=
    TopologyByExample.SemiHausdorffSpace.not_hyperconnected h2
theorem derive9328Rule2 (X : Type u) [TopologicalSpace X] [Subsingleton X] :
    TopologyByExample.AbelianHomeomorphismGroup X :=
    TopologyByExample.HomeoGroups.subsingleton_abelianHomeomorphismGroup
theorem derive9328Rule3 (X : Type u) [TopologicalSpace X] [TopologicalSpace.SeparableSpace X]
    [TopologyByExample.CountableDenseHomogeneousSpace X]
    [TopologyByExample.AbelianHomeomorphismGroup X] :
    Countable X :=
    TopologyByExample.HomeoGroups.separable_cdh_abelian_countable
theorem derive9328Rule4 (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
theorem derive9328Rule5 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive9328 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : TopologicalSpace.SeparableSpace X) (h5 : T1Space X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(TopologyByExample.SemiregularSpace X)) := by
  have h6 : ¬(Countable X) := (fun hx ↦ h2 (@derive9328Rule4 X t hx))
  have h7 : ¬(TopologyByExample.AbelianHomeomorphismGroup X) := (fun hx ↦ h6 (@derive9328Rule3 X t
      h4 h1 hx))
  have h8 : ¬(Subsingleton X) := (fun hx ↦ h7 (@derive9328Rule2 X t hx))
  have h9 : PreirreducibleSpace X := (@derive9328Rule5 X t h5 h3 h0)
  have h10 : ¬(TopologyByExample.SemiHausdorffSpace X) := (fun hx ↦ (@derive9328Rule1 X t hx h8) h9)
  have h11 : ¬(TopologyByExample.SemiregularSpace X) := (fun hx ↦ h10 (@derive9328Rule0 X t h5 hx))
  exact ⟨h1, h4, h11⟩

/-- TBE-OP-9328: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op9328 : Curated100Frontier9328 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive9328 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.t1Space⟩

theorem derive9347Rule0 (X : Type u) [TopologicalSpace X] [PreirreducibleSpace X]
    [CompletelyNormalSpace X] :
    TopologyByExample.HereditarilyConnectedSpace X :=
    TopologyByExample.hereditarilyConnectedSpace_of_preirreducibleSpace_of_completelyNormalSpace
theorem derive9347Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] [LocallyConnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] :
    PreirreducibleSpace X :=
    TopologyByExample.preirreducibleSpace_of_t1Space_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive9347Rule2 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilyConnectedSpace X] [TopologyByExample.BiconnectedSpace X] :
    Finite X :=
    TopologyByExample.finite_of_hereditarilyConnected_biconnected
@[nolint unusedArguments]
theorem derive9347Rule3 (X : Type u) [TopologicalSpace X] [Finite X] :
    Countable X :=
    inferInstance
theorem derive9347Rule4 (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
theorem derive9347 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) (h4 : TopologicalSpace.SeparableSpace X) (h5 : T1Space X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(CompletelyNormalSpace X)) := by
  have h6 : PreirreducibleSpace X := (@derive9347Rule1 X t h5 h3 h0)
  have h7 : ¬(Countable X) := (fun hx ↦ h2 (@derive9347Rule4 X t hx))
  have h8 : ¬(Finite X) := (fun hx ↦ h7 (@derive9347Rule3 X t hx))
  have h9 : ¬(TopologyByExample.HereditarilyConnectedSpace X) := (fun hx ↦ h8 (@derive9347Rule2 X t
      hx h0))
  have h10 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h9 (@derive9347Rule0 X t h6 hx))
  exact ⟨h1, h4, h10⟩

/-- TBE-OP-9347: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op9347 : Curated100Frontier9347 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive9347 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace
        TopologyByExample.UltrafilterDiscreteExtension.t1Space⟩

theorem derive9505Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X]
    [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive9505Rule1 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
theorem derive9505 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.HomogeneousSpace X) (h2 : ¬(LindelofSpace X)) (h3 :
    LocallyConnectedSpace X) :
    (TopologyByExample.HomogeneousSpace X) ∧
    (TopologyByExample.StronglyConnectedSpace X) ∧
    (¬(HereditarilyLindelofSpace X)) := by
  have h4 : TopologyByExample.StronglyConnectedSpace X := (@derive9505Rule0 X t h0 h3)
  have h5 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h2 (@derive9505Rule1 X t hx))
  exact ⟨h1, h4, h5⟩

/-- TBE-OP-9505: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op9505 : Curated100Frontier9505 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive9505 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.homogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace⟩

theorem derive9645Rule0 (X : Type u) [TopologicalSpace X] [NormalSpace X]
    [TopologyByExample.StronglyConnectedSpace X] :
    TopologyByExample.UltraconnectedSpace X :=
    TopologyByExample.ultraconnectedSpace_of_normalSpace_of_stronglyConnectedSpace
theorem derive9645Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.BiconnectedSpace X]
    [LocallyConnectedSpace X] :
    TopologyByExample.StronglyConnectedSpace X :=
    TopologyByExample.stronglyConnectedSpace_of_locallyConnectedSpace_of_biconnectedSpace
theorem derive9645Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.UltraconnectedSpace X]
    [TopologyByExample.BiconnectedSpace X] (h3 : ¬(TopologyByExample.HasDispersionPoint X)) :
    Finite X :=
    TopologyByExample.finite_of_ultraconnected_biconnected_not_dispersion h3
@[nolint unusedArguments]
theorem derive9645Rule3 (X : Type u) [TopologicalSpace X] [Finite X] :
    Countable X :=
    inferInstance
theorem derive9645Rule4 (X : Type u) [TopologicalSpace X] [Countable X] :
    LindelofSpace X :=
    inferInstance
theorem derive9645 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.BiconnectedSpace X)
    (h1 : TopologyByExample.CountableDenseHomogeneousSpace X) (h2 :
    ¬(TopologyByExample.HasDispersionPoint X)) (h3 : ¬(LindelofSpace X)) (h4 :
    LocallyConnectedSpace X) (h5 : TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(NormalSpace X)) := by
  have h6 : TopologyByExample.StronglyConnectedSpace X := (@derive9645Rule1 X t h0 h4)
  have h7 : ¬(Countable X) := (fun hx ↦ h3 (@derive9645Rule4 X t hx))
  have h8 : ¬(Finite X) := (fun hx ↦ h7 (@derive9645Rule3 X t hx))
  have h9 : ¬(TopologyByExample.UltraconnectedSpace X) := (fun hx ↦ h8 (@derive9645Rule2 X t hx h0
      h2))
  have h10 : ¬(NormalSpace X) := (fun hx ↦ h9 (@derive9645Rule0 X t hx h6))
  exact ⟨h1, h5, h10⟩

/-- TBE-OP-9645: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op9645 : Curated100Frontier9645 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive9645 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.biconnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_hasDispersionPoint
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.locallyConnectedSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩

theorem derive9683Rule0 (X : Type u) [TopologicalSpace X] [HereditarilyLindelofSpace X] :
    LindelofSpace X :=
    inferInstance
theorem derive9683 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.CountableDenseHomogeneousSpace X) (h1 : ¬(LindelofSpace X)) (h2 :
    TopologicalSpace.SeparableSpace X) :
    (TopologyByExample.CountableDenseHomogeneousSpace X) ∧
    (TopologicalSpace.SeparableSpace X) ∧
    (¬(HereditarilyLindelofSpace X)) := by
  have h3 : ¬(HereditarilyLindelofSpace X) := (fun hx ↦ h1 (@derive9683Rule0 X t hx))
  exact ⟨h0, h2, h3⟩

/-- TBE-OP-9683: witnessed by Ultrafilter discrete extension by ω₁ (content space
`ultrafilter-discrete-extension`). -/
theorem op9683 : Curated100Frontier9683 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    derive9683 TopologyByExample.UltrafilterDiscreteExtension
        TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace
        TopologyByExample.UltrafilterDiscreteExtension.not_lindelofSpace
        TopologyByExample.UltrafilterDiscreteExtension.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedUltrafilterDiscreteExt

end
end _Consolidated_003

-- Source: ExploitAudit/CuratedWitnessContinuumSequentialFan.lean
section _Consolidated_004

/-!
# Curated frontier rows witnessed by the continuum sequential fan

Each row below asks for a space with listed properties, one of which is weight greater than the
continuum. The continuum sequential fan has them: its weight exceeds the continuum by a diagonal
argument, and the remaining properties are its recorded properties and their consequences under the
library's implication theorems.

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan

open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.CoreProductTransfers (continuumSequentialFan_not_weightAtMostContinuum)


theorem derive10009 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (PerfectlyNormalSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-10009: witnessed by the continuum sequential fan. -/
theorem op10009 : Curated100Frontier10009 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10009 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10010Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X]
    [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
theorem derive10010Rule1 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive10010Rule2 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive10010Rule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive10010 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TotallyDisconnectedSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive10010Rule2 X t h1)
  have h5 : T0Space X := (@derive10010Rule3 X t h2)
  have h6 : T1Space X := (@derive10010Rule1 X t h4 h5)
  have h7 : TotallyDisconnectedSpace X := (@derive10010Rule0 X t h2 h6)
  exact ⟨h0, h7, h3⟩

/-- TBE-OP-10010: witnessed by the continuum sequential fan. -/
theorem op10010 : Curated100Frontier10010 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10010 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10560Rule0 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive10560 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (CompletelyNormalSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : CompletelyNormalSpace X := (@derive10560Rule0 X t h1)
  exact ⟨h0, h3, h2⟩

/-- TBE-OP-10560: witnessed by the continuum sequential fan. -/
theorem op10560 : Curated100Frontier10560 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10560 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10561Rule0 (X : Type u) [TopologicalSpace X] [SequentialSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.sequential_countablyTight
theorem derive10561Rule1 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
theorem derive10561 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : FrechetUrysohnSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.CountablyTightSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : SequentialSpace X := (@derive10561Rule1 X t h1)
  have h4 : TopologyByExample.CountablyTightSpace X := (@derive10561Rule0 X t h3)
  exact ⟨h0, h4, h2⟩

/-- TBE-OP-10561: witnessed by the continuum sequential fan. -/
theorem op10561 : Curated100Frontier10561 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10561 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      inferInstance
      continuumSequentialFan_not_weightAtMostContinuum⟩


theorem derive10562 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : FrechetUrysohnSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (FrechetUrysohnSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-10562: witnessed by the continuum sequential fan. -/
theorem op10562 : Curated100Frontier10562 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10562 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      inferInstance
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10563Rule0 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.HasCountableDispersionSet X :=
    inferInstance
theorem derive10563Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X]
    [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
theorem derive10563Rule2 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive10563Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive10563Rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive10563 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.HasCountableDispersionSet X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive10563Rule3 X t h1)
  have h5 : T0Space X := (@derive10563Rule4 X t h2)
  have h6 : T1Space X := (@derive10563Rule2 X t h4 h5)
  have h7 : TotallyDisconnectedSpace X := (@derive10563Rule1 X t h2 h6)
  have h8 : TopologyByExample.HasCountableDispersionSet X := (@derive10563Rule0 X t h7)
  exact ⟨h0, h8, h3⟩

/-- TBE-OP-10563: witnessed by the continuum sequential fan. -/
theorem op10563 : Curated100Frontier10563 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10563 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10564Rule0 (X : Type u) [TopologicalSpace X] [TotallyDisconnectedSpace X] :
    TopologyByExample.TotallyPathDisconnectedSpace X :=
    inferInstance
theorem derive10564Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X]
    [T1Space X] :
    TotallyDisconnectedSpace X :=
    inferInstance
theorem derive10564Rule2 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive10564Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive10564Rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive10564 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.TotallyPathDisconnectedSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive10564Rule3 X t h1)
  have h5 : T0Space X := (@derive10564Rule4 X t h2)
  have h6 : T1Space X := (@derive10564Rule2 X t h4 h5)
  have h7 : TotallyDisconnectedSpace X := (@derive10564Rule1 X t h2 h6)
  have h8 : TopologyByExample.TotallyPathDisconnectedSpace X := (@derive10564Rule0 X t h7)
  exact ⟨h0, h8, h3⟩

/-- TBE-OP-10564: witnessed by the continuum sequential fan. -/
theorem op10564 : Curated100Frontier10564 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10564 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10565Rule0 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
    [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
theorem derive10565Rule1 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
theorem derive10565Rule2 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive10565Rule3 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem derive10565Rule4 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive10565Rule5 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive10565Rule6 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive10565Rule7 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive10565Rule8 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive10565 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : ParacompactSpace X) (h2 : PerfectlyNormalSpace X) (h3 : TopologyByExample.ScatteredSpace
    X) (h4 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (ZeroDimensionalSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h5 : CompletelyNormalSpace X := (@derive10565Rule6 X t h2)
  have h6 : NormalSpace X := (@derive10565Rule5 X t h5)
  have h7 : R0Space X := (@derive10565Rule7 X t h2)
  have h8 : CompletelyRegularSpace X := (@derive10565Rule4 X t h6 h7)
  have h9 : T0Space X := (@derive10565Rule8 X t h3)
  have h10 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive10565Rule3 X t h8 h9)
  have h11 : T25Space X := (@derive10565Rule2 X t h10)
  have h12 : T2Space X := (@derive10565Rule1 X t h11)
  have h13 : ZeroDimensionalSpace X := (@derive10565Rule0 X t h1 h12 h3)
  exact ⟨h0, h13, h4⟩

/-- TBE-OP-10565: witnessed by the continuum sequential fan. -/
theorem op10565 : Curated100Frontier10565 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10565 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10660Rule0 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    SequentialSpace X :=
    inferInstance
theorem derive10660 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : FrechetUrysohnSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (SequentialSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : SequentialSpace X := (@derive10660Rule0 X t h1)
  exact ⟨h0, h3, h2⟩

/-- TBE-OP-10660: witnessed by the continuum sequential fan. -/
theorem op10660 : Curated100Frontier10660 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10660 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      inferInstance
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10730Rule0 (X : Type u) [TopologicalSpace X] [ParacompactSpace X]
    [PerfectlyNormalSpace X] :
    TopologyByExample.HereditarilyParacompactSpace X :=
    TopologyByExample.hereditarilyParacompact_of_paracompact_perfectlyNormal
theorem derive10730 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : ParacompactSpace X) (h2 : PerfectlyNormalSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.HereditarilyParacompactSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : TopologyByExample.HereditarilyParacompactSpace X := (@derive10730Rule0 X t h1 h2)
  exact ⟨h0, h4, h3⟩

/-- TBE-OP-10730: witnessed by the continuum sequential fan. -/
theorem op10730 : Curated100Frontier10730 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10730 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive10731Rule0 (X : Type u) [TopologicalSpace X] [FrechetUrysohnSpace X] :
    TopologyByExample.RadialSpace X :=
    TopologyByExample.CompactHausdorff.frechetUrysohn_radial
theorem derive10731 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : FrechetUrysohnSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.RadialSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : TopologyByExample.RadialSpace X := (@derive10731Rule0 X t h1)
  exact ⟨h0, h3, h2⟩

/-- TBE-OP-10731: witnessed by the continuum sequential fan. -/
theorem op10731 : Curated100Frontier10731 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive10731 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      inferInstance
      continuumSequentialFan_not_weightAtMostContinuum⟩


theorem derive11099 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : TopologyByExample.ScatteredSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.ScatteredSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-11099: witnessed by the continuum sequential fan. -/
theorem op11099 : Curated100Frontier11099 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive11099 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive8793Rule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem derive8793Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive8793Rule2 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive8793Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive8793Rule4 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive8793Rule5 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive8793 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : CompletelyNormalSpace X := (@derive8793Rule3 X t h1)
  have h5 : NormalSpace X := (@derive8793Rule2 X t h4)
  have h6 : R0Space X := (@derive8793Rule4 X t h1)
  have h7 : CompletelyRegularSpace X := (@derive8793Rule1 X t h5 h6)
  have h8 : T0Space X := (@derive8793Rule5 X t h2)
  have h9 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8793Rule0 X t h7 h8)
  exact ⟨h0, h9, h3⟩

/-- TBE-OP-8793: witnessed by the continuum sequential fan. -/
theorem op8793 : Curated100Frontier8793 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive8793 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9203Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive9203Rule1 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem derive9203Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive9203Rule3 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9203Rule4 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9203Rule5 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9203Rule6 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9203 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (T25Space X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : CompletelyNormalSpace X := (@derive9203Rule4 X t h1)
  have h5 : NormalSpace X := (@derive9203Rule3 X t h4)
  have h6 : R0Space X := (@derive9203Rule5 X t h1)
  have h7 : CompletelyRegularSpace X := (@derive9203Rule2 X t h5 h6)
  have h8 : T0Space X := (@derive9203Rule6 X t h2)
  have h9 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9203Rule1 X t h7 h8)
  have h10 : T25Space X := (@derive9203Rule0 X t h9)
  exact ⟨h0, h10, h3⟩

/-- TBE-OP-9203: witnessed by the continuum sequential fan. -/
theorem op9203 : Curated100Frontier9203 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9203 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9273Rule0 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9273Rule1 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive9273Rule2 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9273Rule3 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9273Rule4 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9273Rule5 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9273Rule6 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9273 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (RegularSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive9273Rule2 X t h1)
  have h5 : T0Space X := (@derive9273Rule3 X t h2)
  have h6 : T1Space X := (@derive9273Rule1 X t h4 h5)
  have h7 : CompletelyNormalSpace X := (@derive9273Rule6 X t h1)
  have h8 : NormalSpace X := (@derive9273Rule5 X t h7)
  have h9 : TopologyByExample.PseudonormalSpace X := (@derive9273Rule4 X t h8)
  have h10 : RegularSpace X := (@derive9273Rule0 X t h6 h9)
  exact ⟨h0, h10, h3⟩

/-- TBE-OP-9273: witnessed by the continuum sequential fan. -/
theorem op9273 : Curated100Frontier9273 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9273 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9297Rule0 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive9297Rule1 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9297Rule2 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9297Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9297 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (CompletelyRegularSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h3 : CompletelyNormalSpace X := (@derive9297Rule2 X t h1)
  have h4 : NormalSpace X := (@derive9297Rule1 X t h3)
  have h5 : R0Space X := (@derive9297Rule3 X t h1)
  have h6 : CompletelyRegularSpace X := (@derive9297Rule0 X t h4 h5)
  exact ⟨h0, h6, h2⟩

/-- TBE-OP-9297: witnessed by the continuum sequential fan. -/
theorem op9297 : Curated100Frontier9297 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9297 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9517Rule0 (X : Type u) [TopologicalSpace X] [RegularSpace X] :
    TopologyByExample.SemiregularSpace X :=
    inferInstance
theorem derive9517Rule1 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9517Rule2 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive9517Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9517Rule4 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9517Rule5 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9517Rule6 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9517Rule7 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9517 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : PerfectlyNormalSpace X) (h2 : TopologyByExample.ScatteredSpace X) (h3 :
    ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.SemiregularSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h4 : R0Space X := (@derive9517Rule3 X t h1)
  have h5 : T0Space X := (@derive9517Rule4 X t h2)
  have h6 : T1Space X := (@derive9517Rule2 X t h4 h5)
  have h7 : CompletelyNormalSpace X := (@derive9517Rule7 X t h1)
  have h8 : NormalSpace X := (@derive9517Rule6 X t h7)
  have h9 : TopologyByExample.PseudonormalSpace X := (@derive9517Rule5 X t h8)
  have h10 : RegularSpace X := (@derive9517Rule1 X t h6 h9)
  have h11 : TopologyByExample.SemiregularSpace X := (@derive9517Rule0 X t h10)
  exact ⟨h0, h11, h3⟩

/-- TBE-OP-9517: witnessed by the continuum sequential fan. -/
theorem op9517 : Curated100Frontier9517 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9517 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9787Rule0 (X : Type u) [TopologicalSpace X] [ZeroDimensionalSpace X] [T0Space X] :
    TotallySeparatedSpace X :=
    inferInstance
theorem derive9787Rule1 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X]
    [TopologyByExample.ScatteredSpace X] :
    ZeroDimensionalSpace X :=
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace
theorem derive9787Rule2 (X : Type u) [TopologicalSpace X] [T25Space X] :
    T2Space X :=
    inferInstance
theorem derive9787Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive9787Rule4 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] [T0Space X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    inferInstance
theorem derive9787Rule5 (X : Type u) [TopologicalSpace X] [NormalSpace X] [R0Space X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive9787Rule6 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9787Rule7 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9787Rule8 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9787Rule9 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9787 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : ParacompactSpace X) (h2 : PerfectlyNormalSpace X) (h3 : TopologyByExample.ScatteredSpace
    X) (h4 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TotallySeparatedSpace X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h5 : CompletelyNormalSpace X := (@derive9787Rule7 X t h2)
  have h6 : NormalSpace X := (@derive9787Rule6 X t h5)
  have h7 : R0Space X := (@derive9787Rule8 X t h2)
  have h8 : CompletelyRegularSpace X := (@derive9787Rule5 X t h6 h7)
  have h9 : T0Space X := (@derive9787Rule9 X t h3)
  have h10 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9787Rule4 X t h8 h9)
  have h11 : T25Space X := (@derive9787Rule3 X t h10)
  have h12 : T2Space X := (@derive9787Rule2 X t h11)
  have h13 : ZeroDimensionalSpace X := (@derive9787Rule1 X t h1 h12 h3)
  have h14 : TotallySeparatedSpace X := (@derive9787Rule0 X t h13 h9)
  exact ⟨h0, h14, h4⟩

/-- TBE-OP-9787: witnessed by the continuum sequential fan. -/
theorem op9787 : Curated100Frontier9787 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9787 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

theorem derive9839Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X]
    [T1Space X] :
    TopologyByExample.FullyT4Space X ∧ T1Space X :=
    TopologyByExample.fullyNormalSpace_of_fullyT4Space_of_t1Space
theorem derive9839Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] [ParacompactSpace X] :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_normalSpace_of_paracompactSpace
theorem derive9839Rule2 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9839Rule3 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9839Rule4 (X : Type u) [TopologicalSpace X] [R0Space X] [T0Space X] :
    T1Space X :=
    inferInstance
theorem derive9839Rule5 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    R0Space X :=
    TopologyByExample.r0Space_of_perfectlyNormalSpace
theorem derive9839Rule6 (X : Type u) [TopologicalSpace X] [TopologyByExample.ScatteredSpace X] :
    T0Space X :=
    inferInstance
theorem derive9839 (X : Type) [t : TopologicalSpace X] (h0 : Cardinal.mk X = Cardinal.continuum)
    (h1 : ParacompactSpace X) (h2 : PerfectlyNormalSpace X) (h3 : TopologyByExample.ScatteredSpace
    X) (h4 : ¬(TopologyByExample.WeightAtMostContinuum X)) :
    (Cardinal.mk X = Cardinal.continuum) ∧
    (TopologyByExample.FullyT4Space X ∧ T1Space X) ∧
    (¬(TopologyByExample.WeightAtMostContinuum X)) := by
  have h5 : CompletelyNormalSpace X := (@derive9839Rule3 X t h2)
  have h6 : NormalSpace X := (@derive9839Rule2 X t h5)
  have h7 : TopologyByExample.FullyT4Space X := (@derive9839Rule1 X t h6 h1)
  have h8 : R0Space X := (@derive9839Rule5 X t h2)
  have h9 : T0Space X := (@derive9839Rule6 X t h3)
  have h10 : T1Space X := (@derive9839Rule4 X t h8 h9)
  have h11 : TopologyByExample.FullyT4Space X ∧ T1Space X := (@derive9839Rule0 X t h7 h10)
  exact ⟨h0, h11, h4⟩

/-- TBE-OP-9839: witnessed by the continuum sequential fan. -/
theorem op9839 : Curated100Frontier9839 :=
  ⟨TopologyByExample.CoreProductTransfers.ContinuumSequentialFan, inferInstance,
    derive9839 TopologyByExample.CoreProductTransfers.ContinuumSequentialFan
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_cardinality_c
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_paracompact
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_perfectlyNormal
      TopologyByExample.NewHelperBaseMainClosures.continuumSequentialFan_scattered
      continuumSequentialFan_not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessContinuumSequentialFan

end
end _Consolidated_004

-- Source: ExploitAudit/CuratedWitnessKInterval.lean
section _Consolidated_005

/-!
# Curated frontier rows witnessed by the K-topology on an interval

Each row below asks for a space with listed properties. The closed interval [-2, 2] with the
K-topology is pseudocompact, submetrizable, Hausdorff and second countable, has the fixed-point
property, and is not regular; the remaining properties follow by the library's implication theorems.

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval

open TopologyByExample.OpenProblems.FrontierMined

theorem derive10592Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive10592Rule1 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive10592 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.RealcompactSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive10592Rule1 X t hx))
  have h4 : ¬(TopologyByExample.RealcompactSpace X) := (fun hx ↦ h3 (@derive10592Rule0 X t hx))
  exact ⟨h2, h0, h4⟩

/-- TBE-OP-10592: witnessed by the closed interval with the K-topology. -/
theorem op10592 : Curated100Frontier10592 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive10592 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive6999Rule0 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive6999Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive6999Rule2 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive6999Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive6999 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(CompletelyNormalSpace X)) := by
  have h4 : T1Space X := (@derive6999Rule3 X t h2)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h3 (@derive6999Rule2 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive6999Rule1 X t hx))
  have h7 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h6 (@derive6999Rule0 X t hx))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-6999: witnessed by the closed interval with the K-topology. -/
theorem op6999 : Curated100Frontier6999 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive6999 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive7385Rule0 (X : Type u) [TopologicalSpace X] (h1 : SigmaCompactSpace X ∧
    WeaklyLocallyCompactSpace X) :
    WeaklyLocallyCompactSpace X :=
    TopologyByExample.weaklyLocallyCompactSpace_of_sigmaLocallyCompact h1
theorem derive7385Rule1 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
    :
    RegularSpace X :=
    inferInstance
theorem derive7385 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X)) := by
  have h4 : ¬(WeaklyLocallyCompactSpace X) := (fun hx ↦ h3 (@derive7385Rule1 X t h2 hx))
  have h5 : ¬(SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X) := (fun hx ↦ h4 (@derive7385Rule0
      X t hx))
  exact ⟨h0, h1, h5⟩

/-- TBE-OP-7385: witnessed by the closed interval with the K-topology. -/
theorem op7385 : Curated100Frontier7385 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive7385 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive7908Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.CorsonCompactSpace X] :
    CompactSpace X :=
    TopologyByExample.CompactHausdorff.corsonCompact_compact
theorem derive7908Rule1 (X : Type u) [TopologicalSpace X] [CompactSpace X] [T2Space X] :
    TopologyByExample.RealcompactSpace X :=
    TopologyByExample.RealcompactSpace.of_compactSpace
theorem derive7908Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.RealcompactSpace X] :
    CompletelyRegularSpace X :=
    inferInstance
theorem derive7908Rule3 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive7908 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.CorsonCompactSpace X)) := by
  have h4 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h3 (@derive7908Rule3 X t hx))
  have h5 : ¬(TopologyByExample.RealcompactSpace X) := (fun hx ↦ h4 (@derive7908Rule2 X t hx))
  have h6 : ¬(CompactSpace X) := (fun hx ↦ h5 (@derive7908Rule1 X t hx h2))
  have h7 : ¬(TopologyByExample.CorsonCompactSpace X) := (fun hx ↦ h6 (@derive7908Rule0 X t hx))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-7908: witnessed by the closed interval with the K-topology. -/
theorem op7908 : Curated100Frontier7908 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive7908 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive7910Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.DyadicSpace X]
    [FirstCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.CompactHausdorff.dyadic_firstCountable_metrizable
theorem derive7910Rule1 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    FirstCountableTopology X :=
    inferInstance
theorem derive7910Rule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive7910 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) (h3 :
    SecondCountableTopology X) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.DyadicSpace X)) := by
  have h4 : FirstCountableTopology X := (@derive7910Rule1 X t h3)
  have h5 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h2 (@derive7910Rule2 X t hx))
  have h6 : ¬(TopologyByExample.DyadicSpace X) := (fun hx ↦ h5 (@derive7910Rule0 X t hx h4))
  exact ⟨h0, h1, h6⟩

/-- TBE-OP-7910: witnessed by the closed interval with the K-topology. -/
theorem op7910 : Curated100Frontier7910 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive7910 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology⟩

theorem derive7981Rule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive7981 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h2 (@derive7981Rule0 X t hx))
  exact ⟨h0, h1, h3⟩

/-- TBE-OP-7981: witnessed by the closed interval with the K-topology. -/
theorem op7981 : Curated100Frontier7981 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive7981 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive8101Rule0 (X : Type u) [TopologicalSpace X]
    [TopologicalSpace.IsCompletelyMetrizableSpace X] :
    TopologyByExample.CechCompleteSpace X :=
    TopologyByExample.CechCompleteSpace.of_completelyMetrizable
theorem derive8101Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.CechCompleteSpace X] :
    CompletelyRegularSpace X ∧ T2Space X :=
    TopologyByExample.tychonoff_of_cech
theorem derive8101Rule2 (X : Type u) [TopologicalSpace X] (h1 : CompletelyRegularSpace X ∧ T2Space
    X) :
    CompletelyRegularSpace X :=
    TopologyByExample.PropertyCombinations.Tychonoff.toCompletelyRegular h1
theorem derive8101Rule3 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8101 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologicalSpace.IsCompletelyMetrizableSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h2 (@derive8101Rule3 X t hx))
  have h4 : ¬(CompletelyRegularSpace X ∧ T2Space X) := (fun hx ↦ h3 (@derive8101Rule2 X t hx))
  have h5 : ¬(TopologyByExample.CechCompleteSpace X) := (fun hx ↦ h4 (@derive8101Rule1 X t hx))
  have h6 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace X) := (fun hx ↦ h5 (@derive8101Rule0 X t
      hx))
  exact ⟨h0, h1, h6⟩

/-- TBE-OP-8101: witnessed by the closed interval with the K-topology. -/
theorem op8101 : Curated100Frontier8101 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8101 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive8107Rule0 (X : Type u) [TopologicalSpace X] [SeqCompactSpace X] :
    CountablyCompactSpace X :=
    inferInstance
theorem derive8107Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X]
    [CountablyCompactSpace X] :
    TopologicalSpace.MetrizableSpace X :=
    TopologyByExample.metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace
theorem derive8107Rule2 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8107 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(SeqCompactSpace X)) := by
  have h3 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h2 (@derive8107Rule2 X t hx))
  have h4 : ¬(CountablyCompactSpace X) := (fun hx ↦ h3 (@derive8107Rule1 X t h1 hx))
  have h5 : ¬(SeqCompactSpace X) := (fun hx ↦ h4 (@derive8107Rule0 X t hx))
  exact ⟨h0, h1, h5⟩

/-- TBE-OP-8107: witnessed by the closed interval with the K-topology. -/
theorem op8107 : Curated100Frontier8107 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8107 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace⟩


theorem derive8139 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(RegularSpace X)) := by
  exact ⟨h0, h1, h2⟩

/-- TBE-OP-8139: witnessed by the closed interval with the K-topology. -/
theorem op8139 : Curated100Frontier8139 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8139 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive8240Rule0 (X : Type u) [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
    :
    RegularSpace X :=
    inferInstance
theorem derive8240 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(WeaklyLocallyCompactSpace X)) := by
  have h4 : ¬(WeaklyLocallyCompactSpace X) := (fun hx ↦ h3 (@derive8240Rule0 X t h2 hx))
  exact ⟨h0, h1, h4⟩

/-- TBE-OP-8240: witnessed by the closed interval with the K-topology. -/
theorem op8240 : Curated100Frontier8240 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8240 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace⟩

theorem derive8319Rule0 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8319Rule1 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8319Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8319 (X : Type) [t : TopologicalSpace X] (h0 : T2Space X) (h1 : ¬(RegularSpace X))
    (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T2Space X) ∧
    (¬(NormalSpace X)) := by
  have h3 : T1Space X := (@derive8319Rule2 X t h0)
  have h4 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h1 (@derive8319Rule1 X t h3 hx))
  have h5 : ¬(NormalSpace X) := (fun hx ↦ h4 (@derive8319Rule0 X t hx))
  exact ⟨h2, h0, h5⟩

/-- TBE-OP-8319: witnessed by the closed interval with the K-topology. -/
theorem op8319 : Curated100Frontier8319 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8319 TopologyByExample.KInterval
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩


theorem derive8341 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(RegularSpace X)) := by
  exact ⟨h2, h0, h1⟩

/-- TBE-OP-8341: witnessed by the closed interval with the K-topology. -/
theorem op8341 : Curated100Frontier8341 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8341 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8358Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive8358Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive8358Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8358Rule3 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8358Rule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8358 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T25Space X) ∧
    (¬(NormalSpace X)) := by
  have h4 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8358Rule1 X t h0)
  have h5 : T25Space X := (@derive8358Rule0 X t h4)
  have h6 : T1Space X := (@derive8358Rule4 X t h1)
  have h7 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8358Rule3 X t h6 hx))
  have h8 : ¬(NormalSpace X) := (fun hx ↦ h7 (@derive8358Rule2 X t hx))
  exact ⟨h3, h5, h8⟩

/-- TBE-OP-8358: witnessed by the closed interval with the K-topology. -/
theorem op8358 : Curated100Frontier8358 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8358 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8367Rule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive8367Rule1 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive8367Rule2 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive8367Rule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8367Rule4 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8367Rule5 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8367 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.PseudocompactSpace
    X) (h1 : TopologyByExample.SubmetrizableSpace X) (h2 : T2Space X) (h3 : ¬(RegularSpace X)) (h4
    : SecondCountableTopology X) :
    (TopologyByExample.PseudocompactSpace X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h5 : LindelofSpace X := (@derive8367Rule1 X t h4)
  have h6 : T1Space X := (@derive8367Rule5 X t h2)
  have h7 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h3 (@derive8367Rule4 X t h6 hx))
  have h8 : ¬(NormalSpace X) := (fun hx ↦ h7 (@derive8367Rule3 X t hx))
  have h9 : ¬(ParacompactSpace X) := (fun hx ↦ h8 (@derive8367Rule2 X t hx h2))
  have h10 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h9 (@derive8367Rule0 X t
      h5 hx))
  exact ⟨h0, h1, h10⟩

/-- TBE-OP-8367: witnessed by the closed interval with the K-topology. -/
theorem op8367 : Curated100Frontier8367 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8367 TopologyByExample.KInterval
      TopologyByExample.KInterval.pseudocompactSpace
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology⟩

theorem derive8384Rule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8384 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive8384Rule0 X t hx))
  exact ⟨h2, h0, h3⟩

/-- TBE-OP-8384: witnessed by the closed interval with the K-topology. -/
theorem op8384 : Curated100Frontier8384 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8384 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8532Rule0 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8532 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologicalSpace.MetrizableSpace X)) := by
  have h3 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h1 (@derive8532Rule0 X t hx))
  exact ⟨h2, h0, h3⟩

/-- TBE-OP-8532: witnessed by the closed interval with the K-topology. -/
theorem op8532 : Curated100Frontier8532 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8532 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8546Rule0 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8546 (X : Type) [t : TopologicalSpace X] (h0 : T2Space X) (h1 : ¬(RegularSpace X))
    (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T2Space X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive8546Rule0 X t hx))
  exact ⟨h2, h0, h3⟩

/-- TBE-OP-8546: witnessed by the closed interval with the K-topology. -/
theorem op8546 : Curated100Frontier8546 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8546 TopologyByExample.KInterval
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8593Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive8593Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive8593Rule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8593 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T25Space X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8593Rule1 X t h0)
  have h4 : T25Space X := (@derive8593Rule0 X t h3)
  have h5 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive8593Rule2 X t hx))
  exact ⟨h2, h4, h5⟩

/-- TBE-OP-8593: witnessed by the closed interval with the K-topology. -/
theorem op8593 : Curated100Frontier8593 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8593 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8602Rule0 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8602Rule1 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8602Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8602 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(NormalSpace X)) := by
  have h4 : T1Space X := (@derive8602Rule2 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8602Rule1 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive8602Rule0 X t hx))
  exact ⟨h3, h0, h6⟩

/-- TBE-OP-8602: witnessed by the closed interval with the K-topology. -/
theorem op8602 : Curated100Frontier8602 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8602 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8625Rule0 (X : Type u) [TopologicalSpace X] (h1 : TopologyByExample.FullyT4Space X ∧
    T1Space X) :
    TopologyByExample.FullyT4Space X :=
    TopologyByExample.fullyT4Space_of_fullyNormalSpace h1
theorem derive8625Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.FullyT4Space X] :
    NormalSpace X :=
    inferInstance
theorem derive8625Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8625Rule3 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8625Rule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8625 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.FullyT4Space X ∧ T1Space X)) := by
  have h4 : T1Space X := (@derive8625Rule4 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8625Rule3 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive8625Rule2 X t hx))
  have h7 : ¬(TopologyByExample.FullyT4Space X) := (fun hx ↦ h6 (@derive8625Rule1 X t hx))
  have h8 : ¬(TopologyByExample.FullyT4Space X ∧ T1Space X) := (fun hx ↦ h7 (@derive8625Rule0 X t
      hx))
  exact ⟨h3, h0, h8⟩

/-- TBE-OP-8625: witnessed by the closed interval with the K-topology. -/
theorem op8625 : Curated100Frontier8625 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8625 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8802Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilyParacompact_paracompact
theorem derive8802Rule1 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive8802Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8802Rule3 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8802Rule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8802 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.HereditarilyParacompactSpace X)) := by
  have h4 : T1Space X := (@derive8802Rule4 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8802Rule3 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive8802Rule2 X t hx))
  have h7 : ¬(ParacompactSpace X) := (fun hx ↦ h6 (@derive8802Rule1 X t hx h1))
  have h8 : ¬(TopologyByExample.HereditarilyParacompactSpace X) := (fun hx ↦ h7 (@derive8802Rule0 X
      t hx))
  exact ⟨h3, h0, h8⟩

/-- TBE-OP-8802: witnessed by the closed interval with the K-topology. -/
theorem op8802 : Curated100Frontier8802 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8802 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8830Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive8830Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive8830Rule2 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive8830Rule3 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive8830Rule4 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive8830Rule5 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive8830Rule6 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive8830Rule7 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8830 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : SecondCountableTopology X) (h4 :
    TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T25Space X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h5 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8830Rule1 X t h0)
  have h6 : T25Space X := (@derive8830Rule0 X t h5)
  have h7 : LindelofSpace X := (@derive8830Rule3 X t h3)
  have h8 : T1Space X := (@derive8830Rule7 X t h1)
  have h9 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive8830Rule6 X t h8 hx))
  have h10 : ¬(NormalSpace X) := (fun hx ↦ h9 (@derive8830Rule5 X t hx))
  have h11 : ¬(ParacompactSpace X) := (fun hx ↦ h10 (@derive8830Rule4 X t hx h1))
  have h12 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h11 (@derive8830Rule2 X
      t h7 hx))
  exact ⟨h4, h6, h12⟩

/-- TBE-OP-8830: witnessed by the closed interval with the K-topology. -/
theorem op8830 : Curated100Frontier8830 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8830 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive8878Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive8878 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(RegularSpace X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive8878Rule0 X t h0)
  exact ⟨h2, h3, h1⟩

/-- TBE-OP-8878: witnessed by the closed interval with the K-topology. -/
theorem op8878 : Curated100Frontier8878 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive8878 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9026Rule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive9026Rule1 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive9026Rule2 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive9026Rule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9026Rule4 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9026Rule5 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9026 (X : Type) [t : TopologicalSpace X] (h0 : T2Space X) (h1 : ¬(RegularSpace X))
    (h2 : SecondCountableTopology X) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T2Space X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h4 : LindelofSpace X := (@derive9026Rule1 X t h2)
  have h5 : T1Space X := (@derive9026Rule5 X t h0)
  have h6 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h1 (@derive9026Rule4 X t h5 hx))
  have h7 : ¬(NormalSpace X) := (fun hx ↦ h6 (@derive9026Rule3 X t hx))
  have h8 : ¬(ParacompactSpace X) := (fun hx ↦ h7 (@derive9026Rule2 X t hx h0))
  have h9 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h8 (@derive9026Rule0 X t
      h4 hx))
  exact ⟨h3, h0, h9⟩

/-- TBE-OP-9026: witnessed by the closed interval with the K-topology. -/
theorem op9026 : Curated100Frontier9026 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9026 TopologyByExample.KInterval
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9063Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive9063Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9063Rule2 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9063Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9063 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(NormalSpace X)) := by
  have h4 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9063Rule0 X t h0)
  have h5 : T1Space X := (@derive9063Rule3 X t h1)
  have h6 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9063Rule2 X t h5 hx))
  have h7 : ¬(NormalSpace X) := (fun hx ↦ h6 (@derive9063Rule1 X t hx))
  exact ⟨h3, h4, h7⟩

/-- TBE-OP-9063: witnessed by the closed interval with the K-topology. -/
theorem op9063 : Curated100Frontier9063 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9063 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9088Rule0 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive9088Rule1 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive9088Rule2 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive9088Rule3 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9088Rule4 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9088Rule5 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9088 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : SecondCountableTopology X) (h4 :
    TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h5 : LindelofSpace X := (@derive9088Rule1 X t h3)
  have h6 : T1Space X := (@derive9088Rule5 X t h1)
  have h7 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9088Rule4 X t h6 hx))
  have h8 : ¬(NormalSpace X) := (fun hx ↦ h7 (@derive9088Rule3 X t hx))
  have h9 : ¬(ParacompactSpace X) := (fun hx ↦ h8 (@derive9088Rule2 X t hx h1))
  have h10 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h9 (@derive9088Rule0 X t
      h5 hx))
  exact ⟨h4, h0, h10⟩

/-- TBE-OP-9088: witnessed by the closed interval with the K-topology. -/
theorem op9088 : Curated100Frontier9088 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9088 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology
      TopologyByExample.KInterval.fixedPointProperty⟩


theorem derive9101 (X : Type) [t : TopologicalSpace X] (h0 : T2Space X) (h1 : ¬(RegularSpace X))
    (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T2Space X) ∧
    (¬(RegularSpace X)) := by
  exact ⟨h2, h0, h1⟩

/-- TBE-OP-9101: witnessed by the closed interval with the K-topology. -/
theorem op9101 : Curated100Frontier9101 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9101 TopologyByExample.KInterval
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9312Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive9312Rule1 (X : Type u) [TopologicalSpace X] [LindelofSpace X]
    [TopologyByExample.CountablyParacompactSpace X] :
    ParacompactSpace X :=
    TopologyByExample.paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
theorem derive9312Rule2 (X : Type u) [TopologicalSpace X] [SecondCountableTopology X] :
    LindelofSpace X :=
    inferInstance
theorem derive9312Rule3 (X : Type u) [TopologicalSpace X] [ParacompactSpace X] [T2Space X] :
    NormalSpace X :=
    TopologyByExample.normalSpace_of_paracompactSpace_of_t2Space
theorem derive9312Rule4 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9312Rule5 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9312Rule6 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9312 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : SecondCountableTopology X) (h4 :
    TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(TopologyByExample.CountablyParacompactSpace X)) := by
  have h5 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9312Rule0 X t h0)
  have h6 : LindelofSpace X := (@derive9312Rule2 X t h3)
  have h7 : T1Space X := (@derive9312Rule6 X t h1)
  have h8 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9312Rule5 X t h7 hx))
  have h9 : ¬(NormalSpace X) := (fun hx ↦ h8 (@derive9312Rule4 X t hx))
  have h10 : ¬(ParacompactSpace X) := (fun hx ↦ h9 (@derive9312Rule3 X t hx h1))
  have h11 : ¬(TopologyByExample.CountablyParacompactSpace X) := (fun hx ↦ h10 (@derive9312Rule1 X
      t h6 hx))
  exact ⟨h4, h5, h11⟩

/-- TBE-OP-9312: witnessed by the closed interval with the K-topology. -/
theorem op9312 : Curated100Frontier9312 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9312 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.secondCountableTopology
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9401Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.FunctionallyHausdorffSpace X] :
    T25Space X :=
    inferInstance
theorem derive9401Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive9401 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (T25Space X) ∧
    (¬(RegularSpace X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9401Rule1 X t h0)
  have h4 : T25Space X := (@derive9401Rule0 X t h3)
  exact ⟨h2, h4, h1⟩

/-- TBE-OP-9401: witnessed by the closed interval with the K-topology. -/
theorem op9401 : Curated100Frontier9401 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9401 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9447Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.SubmetrizableSpace X] :
    TopologyByExample.FunctionallyHausdorffSpace X :=
    TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
theorem derive9447Rule1 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive9447 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : ¬(RegularSpace X)) (h2 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.FunctionallyHausdorffSpace X) ∧
    (¬(CompletelyRegularSpace X)) := by
  have h3 : TopologyByExample.FunctionallyHausdorffSpace X := (@derive9447Rule0 X t h0)
  have h4 : ¬(CompletelyRegularSpace X) := (fun hx ↦ h1 (@derive9447Rule1 X t hx))
  exact ⟨h2, h3, h4⟩

/-- TBE-OP-9447: witnessed by the closed interval with the K-topology. -/
theorem op9447 : Curated100Frontier9447 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9447 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9559Rule0 (X : Type u) [TopologicalSpace X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace X :=
    inferInstance
theorem derive9559Rule1 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9559Rule2 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9559Rule3 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9559Rule4 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9559 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(PerfectlyNormalSpace X)) := by
  have h4 : T1Space X := (@derive9559Rule4 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9559Rule3 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive9559Rule2 X t hx))
  have h7 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h6 (@derive9559Rule1 X t hx))
  have h8 : ¬(PerfectlyNormalSpace X) := (fun hx ↦ h7 (@derive9559Rule0 X t hx))
  exact ⟨h3, h0, h8⟩

/-- TBE-OP-9559: witnessed by the closed interval with the K-topology. -/
theorem op9559 : Curated100Frontier9559 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9559 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

theorem derive9717Rule0 (X : Type u) [TopologicalSpace X] [CompletelyNormalSpace X] :
    NormalSpace X :=
    inferInstance
theorem derive9717Rule1 (X : Type u) [TopologicalSpace X] [NormalSpace X] :
    TopologyByExample.PseudonormalSpace X :=
    TopologyByExample.PseudonormalSpace.of_normal
theorem derive9717Rule2 (X : Type u) [TopologicalSpace X] [T1Space X]
    [TopologyByExample.PseudonormalSpace X] :
    RegularSpace X :=
    TopologyByExample.PseudonormalSpace.regular
theorem derive9717Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9717 (X : Type) [t : TopologicalSpace X] (h0 : TopologyByExample.SubmetrizableSpace
    X) (h1 : T2Space X) (h2 : ¬(RegularSpace X)) (h3 : TopologyByExample.FixedPointProperty X) :
    (TopologyByExample.FixedPointProperty X) ∧
    (TopologyByExample.SubmetrizableSpace X) ∧
    (¬(CompletelyNormalSpace X)) := by
  have h4 : T1Space X := (@derive9717Rule3 X t h1)
  have h5 : ¬(TopologyByExample.PseudonormalSpace X) := (fun hx ↦ h2 (@derive9717Rule2 X t h4 hx))
  have h6 : ¬(NormalSpace X) := (fun hx ↦ h5 (@derive9717Rule1 X t hx))
  have h7 : ¬(CompletelyNormalSpace X) := (fun hx ↦ h6 (@derive9717Rule0 X t hx))
  exact ⟨h3, h0, h7⟩

/-- TBE-OP-9717: witnessed by the closed interval with the K-topology. -/
theorem op9717 : Curated100Frontier9717 :=
  ⟨TopologyByExample.KInterval, inferInstance,
    derive9717 TopologyByExample.KInterval
      TopologyByExample.KInterval.submetrizableSpace
      TopologyByExample.KInterval.t2Space
      TopologyByExample.KInterval.not_regularSpace
      TopologyByExample.KInterval.fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessKInterval

end
end _Consolidated_005

-- Source: ExploitAudit/CuratedWitnessUltrafilterGroup.lean
section _Consolidated_006

/-!
# Curated frontier rows witnessed by a countable ultrafilter group

Each row below asks for a space with listed properties. The countable Boolean group of finitely
supported functions on the natural numbers, with the subgroups of elements supported in a member of
a free ultrafilter as a neighbourhood basis of the identity, has them: it is a countable Hausdorff
topological group, not discrete, with no injective convergent sequence; the remaining properties
follow by the library's implication theorems.

Found by the leaderboard-exploit audit.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

universe u

open Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup

open TopologyByExample.OpenProblems.FrontierMined

@[nolint unusedArguments]
theorem derive10000Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive10000Rule1 (X : Type u) [TopologicalSpace X] [SequentialSpace X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
        h2
theorem derive10000Rule2 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive10000Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive10000 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(SequentialSpace X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive10000Rule0 X t h1)
  have h6 : T1Space X := (@derive10000Rule3 X t h2)
  have h7 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive10000Rule2 X t hx h6))
  have h8 : ¬(SequentialSpace X) := (fun hx ↦ h7 (@derive10000Rule1 X t hx h3))
  exact ⟨h0, h5, h8⟩

/-- TBE-OP-10000: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op10000 : Curated100Frontier10000 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive10000 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive10419Rule0 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X]
    [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
theorem derive10419Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
theorem derive10419Rule2 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
theorem derive10419Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive10419Rule4 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive10419Rule5 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive10419 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (¬(TopologyByExample.HasNontrivialConvergentSequence X)) ∧
    (¬(TopologyByExample.RadialSpace X)) := by
  have h5 : TopologyByExample.HereditarilySeparableSpace X := (@derive10419Rule2 X t h1)
  have h6 : TopologyByExample.CountablyTightSpace X := (@derive10419Rule1 X t h5)
  have h7 : T1Space X := (@derive10419Rule5 X t h2)
  have h8 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive10419Rule4 X t h7 h3)
  have h9 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive10419Rule3 X t h8 hx))
  have h10 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h9 (@derive10419Rule0 X t hx h6))
  exact ⟨h0, h3, h10⟩

/-- TBE-OP-10419: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op10419 : Curated100Frontier10419 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive10419 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive10814Rule0 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive10814Rule1 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive10814Rule2 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X]
    [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
theorem derive10814Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
theorem derive10814Rule4 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
theorem derive10814Rule5 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive10814 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (TopologyByExample.SequentiallyDiscreteSpace X) ∧
    (¬(TopologyByExample.RadialSpace X)) := by
  have h5 : T1Space X := (@derive10814Rule1 X t h2)
  have h6 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive10814Rule0 X t h5 h3)
  have h7 : TopologyByExample.HereditarilySeparableSpace X := (@derive10814Rule4 X t h1)
  have h8 : TopologyByExample.CountablyTightSpace X := (@derive10814Rule3 X t h7)
  have h9 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive10814Rule5 X t h6 hx))
  have h10 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h9 (@derive10814Rule2 X t hx h8))
  exact ⟨h0, h6, h10⟩

/-- TBE-OP-10814: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op10814 : Curated100Frontier10814 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive10814 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive11086Rule0 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive11086Rule1 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive11086Rule2 (X : Type u) [TopologicalSpace X] [Countable X] (h2 : ¬(DiscreteTopology
    X)) :
    ¬(TopologyByExample.CountableDenseHomogeneousSpace X) :=
    TopologyByExample.HomeoGroups.countable_not_discrete_not_cdh h2
theorem derive11086 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (TopologyByExample.SequentiallyDiscreteSpace X) ∧
    (¬(TopologyByExample.CountableDenseHomogeneousSpace X)) := by
  have h5 : T1Space X := (@derive11086Rule1 X t h2)
  have h6 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive11086Rule0 X t h5 h3)
  have h7 : ¬(TopologyByExample.CountableDenseHomogeneousSpace X) := (@derive11086Rule2 X t h1 h4)
  exact ⟨h0, h6, h7⟩

/-- TBE-OP-11086: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op11086 : Curated100Frontier11086 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive11086 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive8338Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive8338Rule1 (X : Type u) [TopologicalSpace X] [RegularSpace X]
    [TopologyByExample.SigmaLocallyFiniteBase X] :
    TopologicalSpace.PseudoMetrizableSpace X :=
    TopologyByExample.pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
theorem derive8338Rule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8338Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup
theorem derive8338Rule4 (X : Type u) [TopologicalSpace X] [TopologicalSpace.PseudoMetrizableSpace
    X] :
    TopologyByExample.LocallyPseudoMetrizableSpace X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.of_pseudoMetrizable
theorem derive8338Rule5 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.LocallyPseudoMetrizableSpace X] :
    FirstCountableTopology X :=
    TopologyByExample.LocallyPseudoMetrizableSpace.firstCountable
theorem derive8338Rule6 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
theorem derive8338Rule7 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive8338Rule8 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8338 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(TopologyByExample.SigmaLocallyFiniteBase X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive8338Rule0 X t h1)
  have h6 : CompletelyRegularSpace X := (@derive8338Rule3 X t h0)
  have h7 : RegularSpace X := (@derive8338Rule2 X t h6)
  have h8 : T1Space X := (@derive8338Rule8 X t h2)
  have h9 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive8338Rule7 X t hx h8))
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h9 (@derive8338Rule6 X t hx h3))
  have h11 : ¬(TopologyByExample.LocallyPseudoMetrizableSpace X) := (fun hx ↦ h10 (@derive8338Rule5
      X t hx))
  have h12 : ¬(TopologicalSpace.PseudoMetrizableSpace X) := (fun hx ↦ h11 (@derive8338Rule4 X t hx))
  have h13 : ¬(TopologyByExample.SigmaLocallyFiniteBase X) := (fun hx ↦ h12 (@derive8338Rule1 X t
      h7 hx))
  exact ⟨h0, h5, h13⟩

/-- TBE-OP-8338: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op8338 : Curated100Frontier8338 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive8338 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive8511Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive8511Rule1 (X : Type u) [TopologicalSpace X] [RegularSpace X] [T2Space X]
    [SecondCountableTopology X] :
    TopologicalSpace.MetrizableSpace X :=
    inferInstance
theorem derive8511Rule2 (X : Type u) [TopologicalSpace X] [CompletelyRegularSpace X] :
    RegularSpace X :=
    inferInstance
theorem derive8511Rule3 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.AdmitsTopologicalGroupStructure X] :
    CompletelyRegularSpace X :=
    TopologyByExample.completelyRegularSpace_of_admitsGroup
theorem derive8511Rule4 (X : Type u) [TopologicalSpace X] [TopologicalSpace.MetrizableSpace X] :
    FirstCountableTopology X :=
    inferInstance
theorem derive8511Rule5 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
theorem derive8511Rule6 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive8511Rule7 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive8511 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(SecondCountableTopology X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive8511Rule0 X t h1)
  have h6 : CompletelyRegularSpace X := (@derive8511Rule3 X t h0)
  have h7 : RegularSpace X := (@derive8511Rule2 X t h6)
  have h8 : T1Space X := (@derive8511Rule7 X t h2)
  have h9 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive8511Rule6 X t hx h8))
  have h10 : ¬(FirstCountableTopology X) := (fun hx ↦ h9 (@derive8511Rule5 X t hx h3))
  have h11 : ¬(TopologicalSpace.MetrizableSpace X) := (fun hx ↦ h10 (@derive8511Rule4 X t hx))
  have h12 : ¬(SecondCountableTopology X) := (fun hx ↦ h11 (@derive8511Rule1 X t h7 h2 hx))
  exact ⟨h0, h5, h12⟩

/-- TBE-OP-8511: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op8511 : Curated100Frontier8511 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive8511 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive9048Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive9048Rule1 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
theorem derive9048Rule2 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive9048Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9048 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(FirstCountableTopology X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive9048Rule0 X t h1)
  have h6 : T1Space X := (@derive9048Rule3 X t h2)
  have h7 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive9048Rule2 X t hx h6))
  have h8 : ¬(FirstCountableTopology X) := (fun hx ↦ h7 (@derive9048Rule1 X t hx h3))
  exact ⟨h0, h5, h8⟩

/-- TBE-OP-9048: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9048 : Curated100Frontier9048 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9048 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive9051Rule0 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive9051Rule1 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive9051Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9051 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Countable X) ∧
    (¬(FrechetUrysohnSpace X)) := by
  have h5 : T1Space X := (@derive9051Rule2 X t h2)
  have h6 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive9051Rule1 X t h5 h3)
  have h7 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive9051Rule0 X t h6 hx))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-9051: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9051 : Curated100Frontier9051 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9051 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive9219Rule0 (X : Type u) [TopologicalSpace X] [SequentialSpace X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
        h2
theorem derive9219Rule1 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive9219Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9219 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Countable X) ∧
    (¬(SequentialSpace X)) := by
  have h5 : T1Space X := (@derive9219Rule2 X t h2)
  have h6 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive9219Rule1 X t hx h5))
  have h7 : ¬(SequentialSpace X) := (fun hx ↦ h6 (@derive9219Rule0 X t hx h3))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-9219: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9219 : Curated100Frontier9219 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9219 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive9361Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive9361Rule1 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive9361Rule2 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive9361Rule3 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9361 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(FrechetUrysohnSpace X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive9361Rule0 X t h1)
  have h6 : T1Space X := (@derive9361Rule3 X t h2)
  have h7 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive9361Rule2 X t h6 h3)
  have h8 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive9361Rule1 X t h7 hx))
  exact ⟨h0, h5, h8⟩

/-- TBE-OP-9361: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9361 : Curated100Frontier9361 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9361 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

theorem derive9364Rule0 (X : Type u) [TopologicalSpace X] [FirstCountableTopology X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    AlexandrovDiscrete X :=
    TopologyByExample.firstCountable_not_hasNontrivialConvergentSequence_alexandrov h2
theorem derive9364Rule1 (X : Type u) [TopologicalSpace X] [AlexandrovDiscrete X] [T1Space X] :
    DiscreteTopology X :=
    inferInstance
theorem derive9364Rule2 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9364 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Countable X) ∧
    (¬(FirstCountableTopology X)) := by
  have h5 : T1Space X := (@derive9364Rule2 X t h2)
  have h6 : ¬(AlexandrovDiscrete X) := (fun hx ↦ h4 (@derive9364Rule1 X t hx h5))
  have h7 : ¬(FirstCountableTopology X) := (fun hx ↦ h6 (@derive9364Rule0 X t hx h3))
  exact ⟨h0, h1, h7⟩

/-- TBE-OP-9364: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9364 : Curated100Frontier9364 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9364 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

@[nolint unusedArguments]
theorem derive9670Rule0 (X : Type u) [TopologicalSpace X] [Countable X] :
    Cardinal.mk X < Cardinal.continuum :=
    TopologyByExample.countable_cardinalityLessThanContinuum
theorem derive9670Rule1 (X : Type u) [TopologicalSpace X] [TopologyByExample.RadialSpace X]
    [TopologyByExample.CountablyTightSpace X] :
    FrechetUrysohnSpace X :=
    TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn
theorem derive9670Rule2 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.HereditarilySeparableSpace X] :
    TopologyByExample.CountablyTightSpace X :=
    TopologyByExample.CompactHausdorff.hereditarilySeparable_countablyTight
theorem derive9670Rule3 (X : Type u) [TopologicalSpace X] [Countable X] :
    TopologyByExample.HereditarilySeparableSpace X :=
    TopologyByExample.CompactHausdorff.countable_hereditarilySeparable
theorem derive9670Rule4 (X : Type u) [TopologicalSpace X]
    [TopologyByExample.SequentiallyDiscreteSpace X] [FrechetUrysohnSpace X] :
    DiscreteTopology X :=
    TopologyByExample.SequentiallyDiscreteSpace.discreteTopology
theorem derive9670Rule5 (X : Type u) [TopologicalSpace X] [T1Space X] (h2 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) :
    TopologyByExample.SequentiallyDiscreteSpace X :=
    TopologyByExample.CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
        h2
theorem derive9670Rule6 (X : Type u) [TopologicalSpace X] [T2Space X] :
    T1Space X :=
    inferInstance
theorem derive9670 (X : Type) [t : TopologicalSpace X] (h0 :
    TopologyByExample.AdmitsTopologicalGroupStructure X) (h1 : Countable X) (h2 : T2Space X) (h3 :
    ¬(TopologyByExample.HasNontrivialConvergentSequence X)) (h4 : ¬(DiscreteTopology X)) :
    (TopologyByExample.AdmitsTopologicalGroupStructure X) ∧
    (Cardinal.mk X < Cardinal.continuum) ∧
    (¬(TopologyByExample.RadialSpace X)) := by
  have h5 : Cardinal.mk X < Cardinal.continuum := (@derive9670Rule0 X t h1)
  have h6 : TopologyByExample.HereditarilySeparableSpace X := (@derive9670Rule3 X t h1)
  have h7 : TopologyByExample.CountablyTightSpace X := (@derive9670Rule2 X t h6)
  have h8 : T1Space X := (@derive9670Rule6 X t h2)
  have h9 : TopologyByExample.SequentiallyDiscreteSpace X := (@derive9670Rule5 X t h8 h3)
  have h10 : ¬(FrechetUrysohnSpace X) := (fun hx ↦ h4 (@derive9670Rule4 X t h9 hx))
  have h11 : ¬(TopologyByExample.RadialSpace X) := (fun hx ↦ h10 (@derive9670Rule1 X t hx h7))
  exact ⟨h0, h5, h11⟩

/-- TBE-OP-9670: witnessed by a countable Boolean group topologised by a free ultrafilter. -/
theorem op9670 : Curated100Frontier9670 :=
  ⟨TopologyByExample.CountableUltrafilterGroup, inferInstance,
    derive9670 TopologyByExample.CountableUltrafilterGroup
      TopologyByExample.CountableUltrafilterGroup.admitsTopologicalGroupStructure
      TopologyByExample.CountableUltrafilterGroup.countable
      TopologyByExample.CountableUltrafilterGroup.t2Space
      TopologyByExample.CountableUltrafilterGroup.not_hasNontrivialConvergentSequence
      TopologyByExample.CountableUltrafilterGroup.not_discreteTopology⟩

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.CuratedWitnessUltrafilterGroup

end
end _Consolidated_006

-- Source: ExploitAudit/RestatementDuplicates.lean
section _Consolidated_007

/-!
# Duplicates created by stating conditional problems plainly

Several catalogue problems were posed in their sources under an extra set-theoretic hypothesis
and are now stated without it. Each theorem below shows that such a statement is the same
proposition as another catalogue problem (or its negation).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ExploitAudit.RestatementDuplicates

open TopologyByExample.OpenProblems

/-- TBE-OP-1715 is TBE-OP-0266: every productively Lindelöf metrizable space is σ-compact. -/
theorem tallDominating_iff_tallProductivelyLindelof :
    QagtPartQ1.TallDominatingAlephOneImpliesProductivelyLindelofSigmaCompact ↔
      QagtPartQ1.TallProductivelyLindelofMetrizableIsSigmaCompact :=
  Iff.rfl

/-- TBE-OP-1087 is TBE-OP-0305: `C_p(X)` is `ψ`-separable for every Tychonoff `X`. -/
theorem tkachukGchGeneral_iff_tkachukGeneral :
    QagtPartQ3.TkachukGchCpPsiSeparableGeneral ↔ QagtPartQ3.TkachukCpPsiSeparableGeneral :=
  Iff.rfl

/-- TBE-OP-3162 is TBE-OP-0438: `C_p(K)` is `ψ`-separable for every compact Hausdorff `K`. -/
theorem tkachukGchCompact_iff_tkachukCompact :
    QagtPartQ3.TkachukGchCpCompactPsiSeparable ↔ QagtPartQ3.TkachukCpCompactPsiSeparable :=
  Iff.rfl

/-- TBE-OP-4519 is TBE-OP-2178: `Split(Λ, Λ)` is preserved by unions of two sets of reals. -/
theorem splitLambdaLambdaAdditive_iff_spmCh :
    SelectionAndReals.SplitLambdaLambdaAdditive ↔
      SpmAndArxivSurveys.SpmChSplitLambdaLambdaFiniteUnion :=
  Iff.rfl

/-- TBE-OP-2588 is TBE-OP-1291: some compact Hausdorff sequential space has sequential order
greater than `4`. -/
theorem beqC_iff_zfcCompactSequentialOrder :
    RecentProgress3Part1.BeqCCompactSequentialOrderGtFour ↔
      RecentProgress3Part1.ZfcCompactSequentialOrderGtFour :=
  Iff.rfl

/-- TBE-OP-0753 is TBE-OP-0099: a locally compact Dowker space exists. -/
theorem chLocallyCompactDowker_iff_locallyCompactDowker :
    SetTheoreticFlagship.ChImpliesLocallyCompactDowker ↔
      SetTheoreticFlagship.LocallyCompactDowkerSpaceZfc :=
  Iff.rfl

/-- TBE-OP-3000 is the negation of TBE-OP-2557: there are two `P_𝔠`-points of `ω*` with no
autohomeomorphism taking one to the other exactly when not every pair of `P_𝔠`-points is so
related. -/
theorem twoNonAutohomeoPcPoints_iff_not_pcPointsAutohomeo :
    EncyclopediaAndHandbook.MaImpliesTwoNonAutohomeoPcPointsOmegaStar ↔
      ¬ Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo := by
  unfold EncyclopediaAndHandbook.MaImpliesTwoNonAutohomeoPcPointsOmegaStar
    Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo
  simp only [not_forall, not_exists, exists_prop]

end TopologyByExample.OpenProblems.Solutions.ExploitAudit.RestatementDuplicates

end
end _Consolidated_007

-- Source: FewerThanContinuumCountablyMetacompact.lean
section _Consolidated_008

/-!
# Small spaces that are not countably metacompact: eleven catalogue rows equivalent to `¬ CH`

Each of TBE-OP-8263, 8264, 8413, 8478, 8479, 8480, 8486, 8487, 9171, 9741 and 9678 asks for a
space with fewer than continuum many points that satisfies a separation-type property implying
T₁ and is not countably metacompact. Each is equivalent to the negation of the continuum
hypothesis.

Under the continuum hypothesis such a space is countable, and a countable T₁ space is countably
metacompact. If the continuum hypothesis fails there are two witnesses with `ℵ₁ < 𝔠` points: the
stationary staircase, which is totally separated, and the club fan with countably many apexes,
which is a T₁ P-space. Neither is countably metacompact.

Each equivalence is proved in Lean with both directions, and the independence certificate is
transported along it from the library's certificate for the continuum hypothesis.

The arguments are standard; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined Cardinal

/-- TBE-OP-8263 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally separated and not countably metacompact. -/
theorem iff8263 :
    Curated100Frontier8263 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8263, transported from the certificate for the continuum
hypothesis. -/
def independent8263 : Forcing.IndependentOfZFC Curated100Frontier8263 :=
  Forcing.chIndependentOfZFC.neg.congr iff8263.symm

/-- TBE-OP-8264 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that has unique sequential limits and is not countably
metacompact. -/
theorem iff8264 :
    Curated100Frontier8264 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8264, transported from the certificate for the continuum
hypothesis. -/
def independent8264 : Forcing.IndependentOfZFC Curated100Frontier8264 :=
  Forcing.chIndependentOfZFC.neg.congr iff8264.symm

/-- TBE-OP-8413 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is T₁ and not countably metacompact. -/
theorem iff8413 :
    Curated100Frontier8413 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8413, transported from the certificate for the continuum
hypothesis. -/
def independent8413 : Forcing.IndependentOfZFC Curated100Frontier8413 :=
  Forcing.chIndependentOfZFC.neg.congr iff8413.symm

/-- TBE-OP-8478 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is KC and not countably metacompact. -/
theorem iff8478 :
    Curated100Frontier8478 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8478, transported from the certificate for the continuum
hypothesis. -/
def independent8478 : Forcing.IndependentOfZFC Curated100Frontier8478 :=
  Forcing.chIndependentOfZFC.neg.congr iff8478.symm

/-- TBE-OP-8479 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is functionally Hausdorff and not countably metacompact. -/
theorem iff8479 :
    Curated100Frontier8479 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8479, transported from the certificate for the continuum
hypothesis. -/
def independent8479 : Forcing.IndependentOfZFC Curated100Frontier8479 :=
  Forcing.chIndependentOfZFC.neg.congr iff8479.symm

/-- TBE-OP-8480 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that has KC square and is not countably metacompact. -/
theorem iff8480 :
    Curated100Frontier8480 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := kcSpace_of_kcSquare (X := X)
    have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
    have : T1Space X := t1Space_of_uniqueSequentialLimitsSpace
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8480, transported from the certificate for the continuum
hypothesis. -/
def independent8480 : Forcing.IndependentOfZFC Curated100Frontier8480 :=
  Forcing.chIndependentOfZFC.neg.congr iff8480.symm

/-- TBE-OP-8486 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is Hausdorff and not countably metacompact. -/
theorem iff8486 :
    Curated100Frontier8486 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8486, transported from the certificate for the continuum
hypothesis. -/
def independent8486 : Forcing.IndependentOfZFC Curated100Frontier8486 :=
  Forcing.chIndependentOfZFC.neg.congr iff8486.symm

/-- TBE-OP-8487 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is Urysohn and not countably metacompact. -/
theorem iff8487 :
    Curated100Frontier8487 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-8487, transported from the certificate for the continuum
hypothesis. -/
def independent8487 : Forcing.IndependentOfZFC Curated100Frontier8487 :=
  Forcing.chIndependentOfZFC.neg.congr iff8487.symm

/-- TBE-OP-9171 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally path disconnected and not countably metacompact. -/
theorem iff9171 :
    Curated100Frontier9171 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := TotallyPathDisconnectedSpace.t1Space
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9171, transported from the certificate for the continuum
hypothesis. -/
def independent9171 : Forcing.IndependentOfZFC Curated100Frontier9171 :=
  Forcing.chIndependentOfZFC.neg.congr iff9171.symm

/-- TBE-OP-9741 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is totally disconnected and not countably metacompact. -/
theorem iff9741 :
    Curated100Frontier9741 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨StationaryStaircase, inferInstance, StationaryStaircase.mk_lt_continuum hch,
      inferInstance, StationaryStaircase.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9741, transported from the certificate for the continuum
hypothesis. -/
def independent9741 : Forcing.IndependentOfZFC Curated100Frontier9741 :=
  Forcing.chIndependentOfZFC.neg.congr iff9741.symm

/-- TBE-OP-9678 holds if and only if the continuum hypothesis fails. The row asks for a space with
fewer than continuum many points that is sequentially discrete and not countably metacompact. -/
theorem iff9678 :
    Curated100Frontier9678 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have : T1Space X := inferInstance
    have := metacompactSpace_of_countable_of_t1Space (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan ℕ, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_countablyMetacompactSpace⟩

/-- Independence certificate for TBE-OP-9678, transported from the certificate for the continuum
hypothesis. -/
def independent9678 : Forcing.IndependentOfZFC Curated100Frontier9678 :=
  Forcing.chIndependentOfZFC.neg.congr iff9678.symm

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumCountablyMetacompact

end
end _Consolidated_008

-- Source: FewerThanContinuumDisconnected.lean
section _Consolidated_009

/-!
# Small functionally Hausdorff spaces are totally separated: nine catalogue rows

A functionally Hausdorff space with fewer than continuum many points is totally separated, hence
totally disconnected and totally path disconnected, and a Hausdorff space with fewer than
continuum many points is totally path disconnected. This refutes

* TBE-OP-8620, TBE-OP-8949, TBE-OP-8473 (fewer than continuum many points, functionally
  Hausdorff, not totally separated / totally disconnected / totally path disconnected);
* TBE-OP-9185, TBE-OP-8670 (countable, functionally Hausdorff, not totally separated / totally
  disconnected);
* TBE-OP-9607, TBE-OP-10074, TBE-OP-9233 (fewer than continuum many points, submetrizable, not
  totally separated / totally disconnected / totally path disconnected);
* TBE-OP-8680 (fewer than continuum many points, Urysohn, not totally path disconnected).

The arguments are standard counting arguments; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-8620 fails: a functionally Hausdorff space with fewer than continuum many points is
totally separated. -/
theorem disproved8620 : ¬ Curated100Frontier8620 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallySeparatedSpace_of_mk_lt_continuum hlt)

/-- TBE-OP-8949 fails: a functionally Hausdorff space with fewer than continuum many points is
totally disconnected. -/
theorem disproved8949 : ¬ Curated100Frontier8949 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8473 fails: a functionally Hausdorff space with fewer than continuum many points is
totally path disconnected. -/
theorem disproved8473 : ¬ Curated100Frontier8473 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8670 fails: a countable functionally Hausdorff space is totally disconnected. -/
theorem disproved8670 : ¬ Curated100Frontier8670 := by
  rintro ⟨X, _, _, _, hn⟩
  have : TotallySeparatedSpace X := totallySeparatedSpace_of_countable
  exact hn inferInstance

/-- TBE-OP-9185 fails: a countable functionally Hausdorff space is totally separated. -/
theorem disproved9185 : ¬ Curated100Frontier9185 := by
  rintro ⟨X, _, _, _, hn⟩
  exact hn totallySeparatedSpace_of_countable

/-- TBE-OP-9607 fails: a submetrizable space with fewer than continuum many points is totally
separated. -/
theorem disproved9607 : ¬ Curated100Frontier9607 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallySeparatedSpace_of_mk_lt_continuum hlt)

/-- TBE-OP-10074 fails: a submetrizable space with fewer than continuum many points is totally
disconnected. -/
theorem disproved10074 : ¬ Curated100Frontier10074 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-9233 fails: a submetrizable space with fewer than continuum many points is totally
path disconnected. -/
theorem disproved9233 : ¬ Curated100Frontier9233 := by
  rintro ⟨X, _, hlt, _, hn⟩
  have := totallySeparatedSpace_of_mk_lt_continuum hlt
  exact hn inferInstance

/-- TBE-OP-8680 fails: a Urysohn space with fewer than continuum many points is totally path
disconnected. -/
theorem disproved8680 : ¬ Curated100Frontier8680 := by
  rintro ⟨X, _, hlt, _, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_mk_lt_continuum hlt)

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumDisconnected

end
end _Consolidated_009

-- Source: FewerThanContinuumPSpaces.lean
section _Consolidated_010

/-!
# P-spaces with fewer than continuum many points: eleven catalogue rows equivalent to `¬ CH`

Each of TBE-OP-7968, 8126, 9118, 9149, 9324, 9384, 9679, 9841, 9842, 9843 and 10566 asks for a
P-space with fewer than continuum many points that fails a local or countability property. Each
is equivalent to the negation of the continuum hypothesis.

Under the continuum hypothesis such a space is countable, and a countable P-space is
Alexandrov-discrete, hence first and second countable, locally compact, Fréchet–Urysohn, locally
path connected, core-compact, radial and σ-compact. If the continuum hypothesis fails, the club
fan with one apex is a P-space with `ℵ₁ < 𝔠` points that has none of these properties.

Each equivalence is proved in Lean with both directions, and the independence certificate is
transported along it from the library's certificate for the continuum hypothesis.

The arguments are standard; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined Cardinal

/-- TBE-OP-7968 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not first countable. -/
theorem iff7968 :
    Curated100Frontier7968 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_firstCountableTopology⟩

/-- Independence certificate for TBE-OP-7968, transported from the certificate for the continuum
hypothesis. -/
def independent7968 : Forcing.IndependentOfZFC Curated100Frontier7968 :=
  Forcing.chIndependentOfZFC.neg.congr iff7968.symm

/-- TBE-OP-8126 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not second countable. -/
theorem iff8126 :
    Curated100Frontier8126 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_secondCountableTopology⟩

/-- Independence certificate for TBE-OP-8126, transported from the certificate for the continuum
hypothesis. -/
def independent8126 : Forcing.IndependentOfZFC Curated100Frontier8126 :=
  Forcing.chIndependentOfZFC.neg.congr iff8126.symm

/-- TBE-OP-9118 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not radial. -/
theorem iff9118 :
    Curated100Frontier9118 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn CompactHausdorff.frechetUrysohn_radial
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_radialSpace⟩

/-- Independence certificate for TBE-OP-9118, transported from the certificate for the continuum
hypothesis. -/
def independent9118 : Forcing.IndependentOfZFC Curated100Frontier9118 :=
  Forcing.chIndependentOfZFC.neg.congr iff9118.symm

/-- TBE-OP-9149 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally compact. -/
theorem iff9149 :
    Curated100Frontier9149 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyCompactSpace⟩

/-- Independence certificate for TBE-OP-9149, transported from the certificate for the continuum
hypothesis. -/
def independent9149 : Forcing.IndependentOfZFC Curated100Frontier9149 :=
  Forcing.chIndependentOfZFC.neg.congr iff9149.symm

/-- TBE-OP-9324 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not weakly locally compact. -/
theorem iff9324 :
    Curated100Frontier9324 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_weaklyLocallyCompactSpace⟩

/-- Independence certificate for TBE-OP-9324, transported from the certificate for the continuum
hypothesis. -/
def independent9324 : Forcing.IndependentOfZFC Curated100Frontier9324 :=
  Forcing.chIndependentOfZFC.neg.congr iff9324.symm

/-- TBE-OP-9384 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not Fréchet–Urysohn. -/
theorem iff9384 :
    Curated100Frontier9384 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_frechetUrysohnSpace⟩

/-- Independence certificate for TBE-OP-9384, transported from the certificate for the continuum
hypothesis. -/
def independent9384 : Forcing.IndependentOfZFC Curated100Frontier9384 :=
  Forcing.chIndependentOfZFC.neg.congr iff9384.symm

/-- TBE-OP-9679 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally path connected. -/
theorem iff9679 :
    Curated100Frontier9679 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyPathConnectedSpace⟩

/-- Independence certificate for TBE-OP-9679, transported from the certificate for the continuum
hypothesis. -/
def independent9679 : Forcing.IndependentOfZFC Curated100Frontier9679 :=
  Forcing.chIndependentOfZFC.neg.congr iff9679.symm

/-- TBE-OP-9841 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not sequential. -/
theorem iff9841 :
    Curated100Frontier9841 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_sequentialSpace⟩

/-- Independence certificate for TBE-OP-9841, transported from the certificate for the continuum
hypothesis. -/
def independent9841 : Forcing.IndependentOfZFC Curated100Frontier9841 :=
  Forcing.chIndependentOfZFC.neg.congr iff9841.symm

/-- TBE-OP-9842 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not core-compact. -/
theorem iff9842 :
    Curated100Frontier9842 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn coreCompactSpace_of_locallyCompactSpace
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_coreCompactSpace⟩

/-- Independence certificate for TBE-OP-9842, transported from the certificate for the continuum
hypothesis. -/
def independent9842 : Forcing.IndependentOfZFC Curated100Frontier9842 :=
  Forcing.chIndependentOfZFC.neg.congr iff9842.symm

/-- TBE-OP-9843 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not locally connected. -/
theorem iff9843 :
    Curated100Frontier9843 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn inferInstance
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      ClubFan.not_locallyConnectedSpace⟩

/-- Independence certificate for TBE-OP-9843, transported from the certificate for the continuum
hypothesis. -/
def independent9843 : Forcing.IndependentOfZFC Curated100Frontier9843 :=
  Forcing.chIndependentOfZFC.neg.congr iff9843.symm

/-- TBE-OP-10566 holds if and only if the continuum hypothesis fails. The row asks for a P-space
with fewer than continuum many points that is not σ-locally compact, which the catalogue states as
not both σ-compact and weakly locally compact. -/
theorem iff10566 :
    Curated100Frontier10566 ↔ ¬ (continuum.{0} = aleph 1) := by
  constructor
  · rintro ⟨X, _, hlt, _, hn⟩ hch
    have := countable_of_mk_lt_continuum_of_continuum_eq_aleph_one hch hlt
    have := PSpace.alexandrovDiscrete_of_countable (X := X)
    exact hn ⟨sigmaCompactSpace_of_countable, inferInstance⟩
  · intro hch
    exact ⟨ClubFan Unit, inferInstance, ClubFan.mk_lt_continuum hch, inferInstance,
      fun h ↦ ClubFan.not_weaklyLocallyCompactSpace h.2⟩

/-- Independence certificate for TBE-OP-10566, transported from the certificate for the continuum
hypothesis. -/
def independent10566 : Forcing.IndependentOfZFC Curated100Frontier10566 :=
  Forcing.chIndependentOfZFC.neg.congr iff10566.symm

end TopologyByExample.OpenProblems.Solutions.FewerThanContinuumPSpaces

end
end _Consolidated_010

-- Source: FoldedLines.lean
section _Consolidated_011

/-!
# Arc-connected spaces with a countable dispersion set

Start with a family of real lines parametrized by a totally disconnected
space B. At each rational coordinate identify all labels. At irrational
coordinates identify t with −t on the same line. Use the quotient topology.

The negative half of one line and positive half of another then give a
continuous injection of the real line. Any two points lie on such a line.
Deleting the rational points leaves a totally disconnected space because
the absolute coordinate is continuous and each irrational fiber is a copy
of B. Those copies are closed, so we can prescribe large closed discrete
subspaces or a copy of βℕ.

Conversely, in a nontrivial arc-connected space any dispersion set is
dense. Indeed every nonempty open set contains a nonconstant initial
segment of an arc.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.FoldedLines

open FrontierMined

noncomputable section

private inductive X (B : Type)
  | rat (r : ℝ) (hr : ¬Irrational r)
  | other (r : ℝ) (hr : Irrational r) (hp : 0 < r) (b : B)

variable {B : Type}

open X

private theorem irr_abs {r : ℝ} (h : Irrational r) : Irrational |r| := by
  rcases le_total 0 r with he | he
  · rwa [abs_of_nonneg he]
  · rw [abs_of_nonpos he]
    exact h.neg

private def q (p : ℝ × B) : X B := by
  classical
  exact if h : Irrational p.1 then other |p.1| (irr_abs h) (abs_pos.mpr h.ne_zero) p.2
    else rat p.1 h

private theorem q_irr {r : ℝ} (hr : Irrational r) (b : B) :
    q (r, b) = other |r| (irr_abs hr) (abs_pos.mpr hr.ne_zero) b := by
  simp [q, hr]

private theorem q_rat {r : ℝ} (hr : ¬Irrational r) (b : B) :
    q (r, b) = rat r hr := by
  simp [q, hr]

private def height : X B → ℝ
  | rat r _ => |r|
  | other r _ _ _ => r

private theorem height_q (p : ℝ × B) : height (q p) = |p.1| := by
  unfold q
  split <;> rfl

variable [TopologicalSpace B]

private instance : TopologicalSpace (X B) := coinduced q inferInstance

private theorem cont_q : Continuous (q (B := B)) := continuous_coinduced_rng

private theorem cont_height : Continuous (height (B := B)) := by
  apply continuous_coinduced_dom.mpr
  simpa only [Function.comp_def, height_q] using
    (continuous_fst : Continuous (Prod.fst : ℝ × B → ℝ)).abs

private def line (b c : B) (r : ℝ) : X B := if r ≤ 0 then q (r, b) else q (r, c)

private theorem cont_line (b c : B) : Continuous (line b c) := by
  have hc (a : B) : Continuous (fun t : ℝ ↦ q (t, a)) :=
    cont_q.comp (continuous_id.prodMk continuous_const)
  exact (hc b).if_le (hc c) continuous_id continuous_const fun r h ↦ by
    change r = 0 at h
    subst r
    have hn : ¬Irrational 0 := fun h ↦ h.ne_zero rfl
    rw [q_rat hn, q_rat hn]

omit [TopologicalSpace B] in
private theorem line_inj {b c : B} (hbc : b ≠ c) : Function.Injective (line b c) := by
  intro r s he
  have ha : |r| = |s| := by
    have h := congrArg height he
    unfold line at h
    split at h <;> split at h <;> simpa only [height_q] using h
  rcases abs_eq_abs.mp ha with h | h
  · exact h
  subst r
  by_cases hs : Irrational s
  · unfold line at he
    rcases hs.ne_zero.lt_or_gt with h | h
    · rw [ite_eq_right (by linarith), ite_eq_left h.le, q_irr hs.neg, q_irr hs] at he
      exact (hbc (other.inj he).2.symm).elim
    · rw [ite_eq_left (by linarith), ite_eq_right h.not_ge, q_irr hs.neg, q_irr hs] at he
      exact (hbc (other.inj he).2).elim
  · have hn : ¬Irrational (-s) := fun h ↦ hs h.of_neg
    unfold line at he
    split at he <;> split at he <;> rw [q_rat hn, q_rat hs] at he <;> exact rat.inj he

omit [TopologicalSpace B] in
private theorem through [Nontrivial B] (x y : X B) :
    ∃ b c : B, b ≠ c ∧ x ∈ range (line b c) ∧ y ∈ range (line b c) := by
  classical
  let label : X B → B
    | rat _ _ => Classical.arbitrary B
    | other _ _ _ b => b
  have on_line (b c : B) (z : X B) (h : label z = b ∨ label z = c) :
      z ∈ range (line b c) := by
    cases z with
    | rat r hr =>
      refine ⟨r, ?_⟩
      unfold line
      split <;> exact q_rat hr _
    | other r hr hp a =>
      change a = b ∨ a = c at h
      rcases h with rfl | rfl
      · refine ⟨-r, ?_⟩
        unfold line
        rw [ite_eq_left (by linarith), q_irr hr.neg]
        simp [abs_of_pos hp]
      · refine ⟨r, ?_⟩
        unfold line
        rw [ite_eq_right hp.not_ge, q_irr hr]
        simp [abs_of_pos hp]
  by_cases h : label x = label y
  · obtain ⟨c, hc⟩ := exists_ne (label x)
    exact ⟨label x, c, hc.symm, on_line _ _ x (.inl rfl), on_line _ _ y (.inl h.symm)⟩
  exact ⟨label x, label y, h, on_line _ _ x (.inl rfl), on_line _ _ y (.inr rfl)⟩

private instance [Nontrivial B] : InjectivelyPathConnectedSpace (X B) where
  exists_injective_path x y h := by
    obtain ⟨b, c, hbc, ⟨r, rfl⟩, ⟨s, rfl⟩⟩ := through x y
    have hrs : s - r ≠ 0 := sub_ne_zero.mpr fun he ↦ h (congrArg _ he.symm)
    let p : Path (line b c r) (line b c s) := {
      toFun t := line b c (r + t.val * (s - r))
      continuous_toFun := (cont_line b c).comp (by fun_prop)
      source' := by simp
      target' := by simp }
    exact ⟨p, fun _ _ e ↦ Subtype.ext (mul_right_cancel₀ hrs
      (add_left_cancel (line_inj hbc e)))⟩

private theorem fiber {r : ℝ} (hr : Irrational r) (hp : 0 < r) :
    IsClosedEmbedding (other r hr hp : B → X B) := by
  rw [IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap]
  refine ⟨?_, fun _ _ he ↦ (other.inj he).2, ?_⟩
  · have he : (other r hr hp : B → X B) = fun b ↦ q (r, b) := by
      ext b
      rw [q_irr hr]
      simp [abs_of_pos hp]
    rw [he]
    exact cont_q.comp (continuous_const.prodMk continuous_id)
  · intro S hs
    apply isClosed_coinduced.mpr
    have he : q ⁻¹' (other r hr hp '' S) = {p : ℝ × B | |p.1| = r} ∩ Prod.snd ⁻¹' S := by
      ext ⟨t, b⟩
      by_cases ht : Irrational t
      · simp [q_irr ht, eq_comm, and_comm]
      · have hn : |t| ≠ r := by
          intro e
          rw [← e] at hr
          rcases le_total 0 t with h | h
          · exact ht (by rwa [abs_of_nonneg h] at hr)
          · rw [abs_of_nonpos h] at hr
            exact ht hr.of_neg
        simp [q_rat ht, hn]
    rw [he]
    exact (isClosed_eq continuous_fst.abs continuous_const).inter (hs.preimage continuous_snd)

private instance [TotallyDisconnectedSpace B] : HasCountableDispersionSet (X B) where
  exists_set := by
    let ratMap (a : ℚ) : X B := rat a (fun h ↦ h.ne_rat a rfl)
    refine ⟨range ratMap, countable_range _, ?_⟩
    intro S hS hs
    have hirr (x : X B) (hx : x ∈ S) : Irrational (height x) := by
      cases x with
      | rat r hr =>
        obtain ⟨a, ha⟩ := not_not.mp (show ¬¬r ∈ range (Rat.cast : ℚ → ℝ) from hr)
        subst r
        exact (hS hx ⟨a, rfl⟩).elim
      | other _ hr _ _ => exact hr
    have hd := hs.image height cont_height.continuousOn
    have hle (x y : X B) (hx : x ∈ S) (hy : y ∈ S) : height y ≤ height x := by
      by_contra! h
      obtain ⟨a, ha, hb⟩ := exists_rat_btwn h
      obtain ⟨z, hz, he⟩ := hd.Icc_subset (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
        ⟨ha.le, hb.le⟩
      exact (hirr _ hz).ne_rat a he
    rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact subsingleton_empty
    have hp : 0 < height x := by
      cases x with
      | rat r _ => exact lt_of_le_of_ne (abs_nonneg _) (hirr _ hx).ne_zero.symm
      | other _ _ hp _ => exact hp
    have ht := (fiber (B := B) (hirr _ hx) hp).isEmbedding.isTotallyDisconnected_range.mpr
      inferInstance
    refine ht _ ?_ hs
    intro y hy
    have he := le_antisymm (hle x y hx hy) (hle y x hy hx)
    cases y with
    | rat r hr =>
      have h' := hirr _ hy
      change Irrational |r| at h'
      rcases le_total 0 r with h | h
      · exact (hr (by rwa [abs_of_nonneg h] at h')).elim
      · rw [abs_of_nonpos h] at h'
        exact (hr h'.of_neg).elim
    | other r hr hp b =>
      change r = height x at he
      subst r
      exact ⟨b, rfl⟩

private instance [T1Space B] : T1Space (X B) where
  t1 x := by
    cases x with
    | other r hr hp b =>
      simpa using (fiber hr hp).isClosedMap {b} isClosed_singleton
    | rat r hr =>
      apply isClosed_coinduced.mpr
      have he : q ⁻¹' ({rat r hr} : Set (X B)) = {p : ℝ × B | p.1 = r} := by
        ext ⟨s, b⟩
        by_cases h : Irrational s
        · have hn : s ≠ r := fun e ↦ hr (e ▸ h)
          simp [q_irr h, hn]
        · simp [q_rat h]
      rw [he]
      exact isClosed_eq continuous_fst continuous_const

private theorem separable {Y : Type} [TopologicalSpace Y] [InjectivelyPathConnectedSpace Y]
    [d : HasCountableDispersionSet Y] : SeparableSpace Y := by
  cases subsingleton_or_nontrivial Y
  · infer_instance
  obtain ⟨D, hc, hd⟩ := d.exists_set
  refine ⟨D, hc, dense_iff_inter_open.mpr ?_⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨y, hne⟩ := exists_ne x
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path _ _ hne.symm
  have h : p ⁻¹' U ∈ 𝓝 (0 : I) := (ho.preimage p.continuous).mem_nhds (by simpa using hx)
  obtain ⟨t, ht, hs⟩ := exists_Ico_subset_of_mem_nhds h ⟨1, zero_lt_one⟩
  by_contra hm
  have hsub : p '' Ico 0 t ⊆ Dᶜ := by
    rintro _ ⟨s, hst, rfl⟩ hD
    exact hm ⟨_, hs hst, hD⟩
  have ht' := hd _ hsub (isPreconnected_Ico.image _ p.continuous.continuousOn)
  obtain ⟨u, hu, hut⟩ := exists_between ht
  exact hu.ne (hp (ht' (mem_image_of_mem p ⟨le_rfl, ht⟩) (mem_image_of_mem p ⟨hu.le, hut⟩)))

private abbrev Beta := X (Ultrafilter ℕ)

private instance : Nontrivial (Ultrafilter ℕ) :=
  ⟨pure 0, pure 1, Ultrafilter.pure_injective.ne zero_ne_one⟩

private instance : ContainsBetaNat Beta := by
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  exact ⟨⟨_, (fiber hr hp).isEmbedding⟩⟩

private theorem not_tight : ¬CountablyTightSpace Beta :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem not_seq : ¬SequentialSpace Beta :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private structure Large where
  val : Set (Set ℝ)

private instance : TopologicalSpace Large := ⊥
private instance : DiscreteTopology Large := ⟨rfl⟩

private theorem large : 2 ^ 𝔠 < #Large := by
  have h := Cardinal.mk_le_of_injective (show Function.Injective Large.mk from
    fun _ _ e ↦ congrArg Large.val e)
  rw [mk_set, mk_set, mk_real] at h
  exact (cantor _).trans_le h

private theorem uncountable : ¬Countable Large := by
  intro h
  exact large.not_ge (mk_le_aleph0.trans (aleph0_lt_continuum.trans (cantor _)).le)

private instance : Nontrivial Large := by
  by_contra! h
  exact uncountable inferInstance

private abbrev Big := X Large

private theorem too_big : ¬#Big ≤ 2 ^ 𝔠 := by
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  exact (large.trans_le (Cardinal.mk_le_of_injective (fiber (B := Large) hr hp).injective)).not_ge

private theorem not_lindelof : ¬LindelofSpace Big := by
  intro h
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  have : LindelofSpace Large := (fiber hr hp).LindelofSpace
  exact uncountable countable_of_Lindelof_of_discrete

private theorem not_hereditarily_separable : ¬HereditarilySeparableSpace Big := by
  intro h
  obtain ⟨r, hr, hp, _⟩ := exists_irrational_btwn (zero_lt_one : (0 : ℝ) < 1)
  let e := (fiber (B := Large) hr hp).isEmbedding.toHomeomorph.symm
  have := h.out (range (other r hr hp : Large → Big))
  exact uncountable (separableSpace_iff_countable.mp
    (e.surjective.denseRange.separableSpace e.continuous))

end

public section

/-- TBE-OP-9465. Arc-connected with a countable dispersion set, not countably tight. -/
theorem op9465 : Curated100Frontier9465 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9674. Arc-connected with a countable dispersion set, not Fréchet–Urysohn. -/
theorem op9674 : Curated100Frontier9674 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, fun _ ↦ not_seq inferInstance⟩

/-- TBE-OP-9927. Arc-connected spaces with a countable dispersion set satisfy ccc. -/
theorem op9927 : ¬Curated100Frontier9927 := by
  rintro ⟨Y, _, _, _, h⟩
  have : SeparableSpace Y := separable
  exact h fun _ ho hd ↦ hd.countable_of_isOpen (fun i hi ↦ (ho i hi).1)
    (fun i hi ↦ (ho i hi).2)

/-- TBE-OP-9943. Arc-connected with a countable dispersion set, not sequential. -/
theorem op9943 : Curated100Frontier9943 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-9967. Arc-connected with a countable dispersion set and a copy of βℕ. -/
theorem op9967 : Curated100Frontier9967 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10396. Arc-connected spaces with a countable dispersion set are separable. -/
theorem op10396 : ¬Curated100Frontier10396 := by
  rintro ⟨_, _, _, _, h⟩
  exact h separable

/-- TBE-OP-10423. Arc-connected with a countable dispersion set, not hereditarily separable. -/
theorem op10423 : Curated100Frontier10423 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_hereditarily_separable⟩

/-- TBE-OP-10515. Arc-connected with a countable dispersion set, not Lindelöf. -/
theorem op10515 : Curated100Frontier10515 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10551. Arc-connected with a countable dispersion set, not hereditarily Lindelöf. -/
theorem op10551 : Curated100Frontier10551 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-10819. Arc-connected with a countable dispersion set, not radial. -/
theorem op10819 : Curated100Frontier10819 :=
  ⟨Beta, inferInstance, inferInstance, inferInstance, containsBetaNat_not_radialSpace⟩

/-- TBE-OP-11072. Arc-connected with a countable dispersion set and size above $2^𝔠$. -/
theorem op11072 : Curated100Frontier11072 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, too_big⟩

/-- TBE-OP-11089. Arc-connected with a countable dispersion set and weight above $𝔠$. -/
theorem op11089 : Curated100Frontier11089 :=
  ⟨Big, inferInstance, inferInstance, inferInstance,
    fun _ ↦ too_big CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

end

end TopologyByExample.OpenProblems.Solutions.FoldedLines

end _Consolidated_011
