/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.StandardStoneDiscrete
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.KleinBottleCDH
public import TopologyByExample.Spaces.ListWedge
public import TopologyByExample.Spaces.RigidCubeQuotient.Properties
public import TopologyByExample.Spaces.SequenceLinePreimageInBetaD
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWTorus
public import TopologyByExample.Theorems.CccSigmaLocallyFiniteBase
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
public import TopologyByExample.Theorems.CompactPathlessCone
public import TopologyByExample.Theorems.CompactScatteredAndT1Biconnected
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.CuratedPruningPass2
public import TopologyByExample.Theorems.DenseFilterExpansion
public import TopologyByExample.Theorems.DiamondScatteredQuotient
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.ExcludedPointTopologies
public import TopologyByExample.Theorems.FilterAttachment
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HereditarilyConnectedDispersion
public import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HyperconnectedSobriety
public import TopologyByExample.Theorems.Indiscrete
public import TopologyByExample.Theorems.KappaDowker.Normal
public import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
public import TopologyByExample.Theorems.NoetherianParacompact
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OrdinalClosure
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PathsWithoutSequences
public import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishBiconnectedVL.JumpStrip
public import TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesOperators2
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.RayExtensions
public import TopologyByExample.Theorems.RearrangementNumber.Riemann
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SigmaDiscreteBase
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Theorems.SizeTwoGapResolutions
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
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin028
public import TopologyByExample.Theorems.SparseTwin045
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Theorems.SparseTwin057
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.SparseTwin061
public import TopologyByExample.Theorems.SparseTwin064
public import TopologyByExample.Theorems.SparseTwin070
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
public import TopologyByExample.Theorems.TriageBatch5Theorems
public import TopologyByExample.Theorems.TwinPoints
public import TopologyByExample.Theorems.UltraconnectedBiconnected
public import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.ZeroSetCompactness

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer004`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CuratedContentWitnesses1.lean
section _Consolidated_001

/-!
# Content witnesses for nine open problems

Each theorem exhibits an existing library space as a witness to one open problem, with every
required property taken from a declaration already in the library:

* the ultrafilter discrete extension `ℕ ⊔ ω₁` witnesses TBE-OP-8912 (not countably paracompact),
  and TBE-OP-10085 (not hereditarily separable);
* the preimage of the diagonal sequence line in `βD` witnesses TBE-OP-10533 (not countably
  paracompact), TBE-OP-10177 (not countably paracompact) and TBE-OP-10166 (not paracompact);
* the suspension of the real projective plane witnesses TBE-OP-11019 and TBE-OP-11020 (not
  aspherical);
* the Klein bottle witnesses TBE-OP-10870 and TBE-OP-10766 (non-abelian fundamental group).

This file was written by Claude (Anthropic's AI model) working under the direction of Lucas
Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedContentWitnesses1

open Set Filter Topology TopologicalSpace

/-! ### The ultrafilter discrete extension -/

/-- The ultrafilter discrete extension is not countable extent. -/
private theorem ufde_not_countableExtent :
    ¬(∀ s : Set TopologyByExample.UltrafilterDiscreteExtension, ¬ s.Countable →
      ∃ x, AccPt x (𝓟 s)) :=
  mt TopologyByExample.Cardinals.extent_eq_aleph0_iff.mpr
    (ne_of_gt (lt_of_lt_of_le Cardinal.aleph0_lt_aleph_one
      TopologyByExample.Cardinals.Standard.ultraDiscrete_extent))

/-- The ultrafilter discrete extension is not countably paracompact. -/
private theorem ufde_not_countablyParacompact :
    ¬CountablyParacompactSpace TopologyByExample.UltrafilterDiscreteExtension := by
  intro h
  have := h
  have hcc : CountablyCompactSpace TopologyByExample.UltrafilterDiscreteExtension :=
    TopologyByExample.countablyCompactSpace_of_countablyParacompactSpace_of_preirreducibleSpace
  exact ufde_not_countableExtent
    (TopologyByExample.countableExtent_of_limitPointCompact
      (TopologyByExample.limitPointCompact_of_countablyCompactSpace
        (X := TopologyByExample.UltrafilterDiscreteExtension)))

/-- The ultrafilter discrete extension is not hereditarily separable. -/
private theorem ufde_not_hereditarilySeparable :
    ¬HereditarilySeparableSpace TopologyByExample.UltrafilterDiscreteExtension := fun h => by
  have := h
  exact ufde_not_countableExtent
    TopologyByExample.SizeTwoGapResolutions.countableExtent_of_hereditarilySeparable

/-- `TBE-OP-8912`: the ultrafilter discrete extension is countable dense homogeneous, separable and
not countably paracompact. -/
theorem curated100Frontier8912 : OpenProblems.FrontierMined.Curated100Frontier8912 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace,
    TopologyByExample.UltrafilterDiscreteExtension.separableSpace,
    ufde_not_countablyParacompact⟩

/-- `TBE-OP-10085`: the ultrafilter discrete extension is countable dense homogeneous, separable and
not hereditarily separable. -/
theorem curated100Frontier10085 : OpenProblems.FrontierMined.Curated100Frontier10085 :=
  ⟨TopologyByExample.UltrafilterDiscreteExtension, inferInstance,
    TopologyByExample.UltrafilterDiscreteExtension.countableDenseHomogeneousSpace,
    TopologyByExample.UltrafilterDiscreteExtension.separableSpace,
    ufde_not_hereditarilySeparable⟩

/-! ### The preimage of the diagonal sequence line in `βD` -/

/-- The sequence-line preimage is locally relatively compact. -/
private theorem seq_locallyRelativelyCompact :
    TopologyByExample.LocallyRelativelyCompactSpace
      TopologyByExample.SequenceLinePreimageInBetaD := by
  have := TopologyByExample.SequenceLinePreimageInBetaD.locallyCompactSpace
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU, hxU, hc⟩ :=
    exists_isOpen_superset_and_isCompact_closure (isCompact_singleton (x := x))
  exact ⟨U, hU, hxU rfl, hc⟩

/-- The sequence-line preimage is sequentially discrete. -/
private theorem seq_sequentiallyDiscrete :
    TopologyByExample.SequentiallyDiscreteSpace
      TopologyByExample.SequenceLinePreimageInBetaD := by
  have := TopologyByExample.SequenceLinePreimageInBetaD.extremallyDisconnected
  exact TopologyByExample.SequentiallyDiscreteSpace.of_extremallyDisconnected

/-- The sequence-line preimage is not countably paracompact. -/
private theorem seq_not_countablyParacompact :
    ¬CountablyParacompactSpace TopologyByExample.SequenceLinePreimageInBetaD := fun h => by
  have := h
  exact TopologyByExample.SequenceLinePreimageInBetaD.not_countablyMetacompactSpace inferInstance

/-- The sequence-line preimage is not paracompact. -/
private theorem seq_not_paracompact :
    ¬ParacompactSpace TopologyByExample.SequenceLinePreimageInBetaD := fun h => by
  have := h
  exact seq_not_countablyParacompact inferInstance

/-- `TBE-OP-10533`: the sequence-line preimage is extremally disconnected, locally relatively
compact and not countably paracompact. -/
theorem curated100Frontier10533 : OpenProblems.FrontierMined.Curated100Frontier10533 :=
  ⟨TopologyByExample.SequenceLinePreimageInBetaD, inferInstance,
    TopologyByExample.SequenceLinePreimageInBetaD.extremallyDisconnected,
    seq_locallyRelativelyCompact, seq_not_countablyParacompact⟩

/-- `TBE-OP-10177`: the sequence-line preimage is locally relatively compact, sequentially discrete
and not countably paracompact. -/
theorem curated100Frontier10177 : OpenProblems.FrontierMined.Curated100Frontier10177 :=
  ⟨TopologyByExample.SequenceLinePreimageInBetaD, inferInstance,
    seq_locallyRelativelyCompact, seq_sequentiallyDiscrete, seq_not_countablyParacompact⟩

/-- `TBE-OP-10166`: the sequence-line preimage is extremally disconnected, locally relatively
compact and not paracompact. -/
theorem curated100Frontier10166 : OpenProblems.FrontierMined.Curated100Frontier10166 :=
  ⟨TopologyByExample.SequenceLinePreimageInBetaD, inferInstance,
    TopologyByExample.SequenceLinePreimageInBetaD.extremallyDisconnected,
    seq_locallyRelativelyCompact, seq_not_paracompact⟩

/-! ### The suspension of the real projective plane -/

/-- The suspended projective plane has the fixed-point property. -/
private theorem suspendedPlane_fixedPointProperty :
    FixedPointProperty TopologyByExample.SuspendedPlane := by
  have := TopologyByExample.SuspendedPlane.cwComplexSpace
  have := TopologyByExample.SuspendedPlane.compact
  have := TopologyByExample.SuspendedPlane.rational
  exact TopologyByExample.CWComplexes.cw_compact_rationallyAcyclic_fixedPointProperty

/-- The suspended projective plane is not aspherical. -/
private theorem suspendedPlane_not_aspherical :
    ¬TopologyByExample.AsphericalSpace TopologyByExample.SuspendedPlane := fun ha => by
  have := ha
  have := TopologyByExample.SuspendedPlane.cwComplexSpace
  have := TopologyByExample.SuspendedPlane.compact
  have := TopologyByExample.SuspendedPlane.connected
  have := TopologyByExample.SuspendedPlane.simply
  have : TopologyByExample.AbelianFundamentalGroupSpace TopologyByExample.SuspendedPlane :=
    TopologyByExample.CWComplexes.simplyConnected_abelianFundamentalGroup
  exact TopologyByExample.SuspendedPlane.torsion
    TopologyByExample.CWComplexes.cw_abelian_aspherical_torsionFreeHomology

/-- `TBE-OP-11019`: the suspended projective plane has the fixed-point property, is simply
connected and is not aspherical. -/
theorem curated100Frontier11019 : OpenProblems.FrontierMined.Curated100Frontier11019 :=
  ⟨TopologyByExample.SuspendedPlane, inferInstance, suspendedPlane_fixedPointProperty,
    TopologyByExample.SuspendedPlane.simply, suspendedPlane_not_aspherical⟩

/-- `TBE-OP-11020`: the suspended projective plane has the fixed-point property, a torsion-free
fundamental group and is not aspherical. -/
theorem curated100Frontier11020 : OpenProblems.FrontierMined.Curated100Frontier11020 :=
  ⟨TopologyByExample.SuspendedPlane, inferInstance, suspendedPlane_fixedPointProperty,
    (by have := TopologyByExample.SuspendedPlane.simply
        exact TopologyByExample.CWComplexes.simplyConnected_torsionFreeFundamentalGroup),
    suspendedPlane_not_aspherical⟩

/-! ### The Klein bottle -/

/-- `TBE-OP-10870`: the Klein bottle is countable dense homogeneous, hereditarily separable and has
non-abelian fundamental group. -/
theorem curated100Frontier10870 : OpenProblems.FrontierMined.Curated100Frontier10870 := by
  have := TopologyByExample.KleinBottleCDH.secondCountableTopology
  exact ⟨TopologyByExample.KleinBottle, inferInstance,
    TopologyByExample.KleinBottleCDH.countableDenseHomogeneousSpace,
    TopologyByExample.CompactHausdorff.secondCountable_hereditarilySeparable,
    TopologyByExample.KleinBottle.not_abelianFundamentalGroupSpace⟩

/-- `TBE-OP-10766`: the Klein bottle is countable dense homogeneous, second countable and has
non-abelian fundamental group. -/
theorem curated100Frontier10766 : OpenProblems.FrontierMined.Curated100Frontier10766 := by
  have := TopologyByExample.KleinBottleCDH.secondCountableTopology
  exact ⟨TopologyByExample.KleinBottle, inferInstance,
    TopologyByExample.KleinBottleCDH.countableDenseHomogeneousSpace,
    inferInstance,
    TopologyByExample.KleinBottle.not_abelianFundamentalGroupSpace⟩

end TopologyByExample.OpenProblems.Solutions.CuratedContentWitnesses1

end

end _Consolidated_001

-- Source: ExploitAudit/CuratedUltrafilterDiscreteExt.lean
section _Consolidated_002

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

end _Consolidated_002

-- Source: OrderedSumFrontier.lean
section _Consolidated_003

/-!
# The ordered sum of the double arrow and a closed interval

Countable dense homogeneity fails on the interval summand. The compact
double arrow obstructs even submetrizability of the sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.OrderedSumFrontier

open FrontierMined TopologicalSpace
open scoped unitInterval

/-- TBE-OP-10633. The two compact ordered summands account for the two obstructions. -/
theorem row10633 : Curated100Frontier10633 := by
  refine ⟨DoubleArrow ⊕ I, inferInstance, ?_, ?_, ?_⟩
  · obtain ⟨o, ho⟩ := DoubleArrow.completeOrderWitness
    exact CompactHausdorff.sum_linearlyOrderable_iff_of_compact.mpr
      ⟨⟨o.toLinearOrder, ho⟩, ⟨inferInstance, inferInstance⟩⟩
  · intro h
    exact PolishSpaces.unitInterval_not_countableDenseHomogeneous
      (PolishSpaces.sum_cdh_iff_of_totallyDisconnected_connected_nontrivial.mp h).2
  intro h
  have := (Factors.sum_submetric_iff.mp h).1
  exact DoubleArrow.not_metrizableSpace
    metrizableSpace_of_submetrizableSpace_of_countablyCompactSpace

/-- TBE-OP-9918. A non-submetrizable sum is in particular nonmetrizable. -/
theorem row9918 : Curated100Frontier9918 := by
  obtain ⟨X, t, ho, hc, hs⟩ := row10633
  exact ⟨X, t, ho, hc, fun _ ↦ hs SubmetrizableSpace.of_metrizableSpace⟩

end TopologyByExample.OpenProblems.Solutions.OrderedSumFrontier

end

end _Consolidated_003

-- Source: TbeOp6663.lean
section _Consolidated_004

/-!
# TBE-OP-6663 and further properties of a rigid dyadic continuum

The labelled interval quotient has cardinality greater than the size of the power set of
the reals. Thus its weight exceeds the continuum. A dyadic compactum of this weight
contains an embedded copy of the Stone–Čech compactification of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6663

open FrontierMined CompactHausdorff RigidCubeQuotient RigidCubeQuotient.Continuum

private abbrev X := RigidCubeQuotient.Continuum

private theorem no_weight : ¬WeightAtMostContinuum X := not_weightAtMostContinuum

private theorem no_sep : ¬SeparableSpace X := not_separableSpace

private theorem no_second : ¬SecondCountableTopology X := not_secondCountableTopology

private theorem beta : ContainsBetaNat X := containsBetaNat

private theorem no_seqCompact : ¬SeqCompactSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_t2_not_seqCompact

private theorem no_cn : ¬CompletelyNormalSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_completelyNormal

private theorem no_hp : ¬HereditarilyParacompactSpace X :=
  fun _ ↦ no_cn hereditarilyParacompact_t2_completelyNormal

private theorem no_ct : ¬CountablyTightSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_countablyTight

private theorem no_sequential : ¬SequentialSpace X :=
  fun _ ↦ no_ct sequential_countablyTight

private theorem no_frechet : ¬FrechetUrysohnSpace X :=
  fun _ ↦ no_sequential inferInstance

private theorem no_radial : ¬RadialSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_radialSpace

private theorem arc : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace

private theorem local_arc : LocallyInjectivelyPathConnectedSpace X
    := locallyInjectivelyPathConnectedSpace

/-- TBE-OP-6663 follows from the labelled interval quotient. -/
theorem op6663 : Curated100Frontier6663 :=
  ⟨X, inferInstance, dyadic, rigid, no_second⟩

/-- TBE-OP-6788 follows from the labelled interval quotient. -/
theorem op6788 : Curated100Frontier6788 :=
  ⟨X, inferInstance, dyadic, rigid, no_sep⟩

/-- TBE-OP-6860 follows from the labelled interval quotient. -/
theorem op6860 : Curated100Frontier6860 :=
  ⟨X, inferInstance, beta, dyadic, rigid⟩

/-- TBE-OP-6916 follows from the labelled interval quotient. -/
theorem op6916 : Curated100Frontier6916 :=
  ⟨X, inferInstance, dyadic, rigid, large.not_ge⟩

/-- TBE-OP-6952 follows from the labelled interval quotient. -/
theorem op6952 : Curated100Frontier6952 :=
  ⟨X, inferInstance, dyadic, rigid, no_seqCompact⟩

/-- TBE-OP-7235 follows from the labelled interval quotient. -/
theorem op7235 : Curated100Frontier7235 :=
  ⟨X, inferInstance, inferInstance, rigid, large.not_ge⟩

/-- TBE-OP-7379 follows from the labelled interval quotient. -/
theorem op7379 : Curated100Frontier7379 :=
  ⟨X, inferInstance, beta, inferInstance, rigid⟩

/-- TBE-OP-7426 follows from the labelled interval quotient. -/
theorem op7426 : Curated100Frontier7426 :=
  ⟨X, inferInstance, inferInstance, rigid, no_ct⟩

/-- TBE-OP-7949 follows from the labelled interval quotient. -/
theorem op7949 : Curated100Frontier7949 :=
  ⟨X, inferInstance, rigid, no_hp, no_sep⟩

/-- TBE-OP-8015 follows from the labelled interval quotient. -/
theorem op8015 : Curated100Frontier8015 :=
  ⟨X, inferInstance, beta, rigid, no_sep⟩

/-- TBE-OP-8102 follows from the labelled interval quotient. -/
theorem op8102 : Curated100Frontier8102 :=
  ⟨X, inferInstance, rigid, no_ct, no_dispersion⟩

/-- TBE-OP-8300 follows from the labelled interval quotient. -/
theorem op8300 : Curated100Frontier8300 :=
  ⟨X, inferInstance, coreCompactSpace_of_locallyCompactSpace, rigid, no_ct⟩

/-- TBE-OP-8776 follows from the labelled interval quotient. -/
theorem op8776 : Curated100Frontier8776 :=
  ⟨X, inferInstance, rigid, no_cn, no_sep⟩

/-- TBE-OP-8818 follows from the labelled interval quotient. -/
theorem op8818 : Curated100Frontier8818 :=
  ⟨X, inferInstance, beta, rigid, large.not_ge⟩

/-- TBE-OP-9227 follows from the labelled interval quotient. -/
theorem op9227 : Curated100Frontier9227 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), beta, rigid⟩

/-- TBE-OP-9235 follows from the labelled interval quotient. -/
theorem op9235 : Curated100Frontier9235 :=
  ⟨X, inferInstance, beta, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid⟩

/-- TBE-OP-9274 follows from the labelled interval quotient. -/
theorem op9274 : Curated100Frontier9274 :=
  ⟨X, inferInstance, beta, rigid, no_dispersion⟩

/-- TBE-OP-9352 follows from the labelled interval quotient. -/
theorem op9352 : Curated100Frontier9352 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid,
      no_frechet⟩

/-- TBE-OP-9388 follows from the labelled interval quotient. -/
theorem op9388 : Curated100Frontier9388 :=
  ⟨X, inferInstance, beta, rigid, no_weight⟩

/-- TBE-OP-9605 follows from the labelled interval quotient. -/
theorem op9605 : Curated100Frontier9605 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_ct⟩

/-- TBE-OP-9633 follows from the labelled interval quotient. -/
theorem op9633 : Curated100Frontier9633 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid, no_ct⟩

/-- TBE-OP-9675 follows from the labelled interval quotient. -/
theorem op9675 : Curated100Frontier9675 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_frechet⟩

/-- TBE-OP-9698 follows from the labelled interval quotient. -/
theorem op9698 : Curated100Frontier9698 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid,
      no_radial⟩

/-- TBE-OP-9845 follows from the labelled interval quotient. -/
theorem op9845 : Curated100Frontier9845 :=
  ⟨X, inferInstance, beta, coreCompactSpace_of_locallyCompactSpace, rigid⟩

/-- TBE-OP-9898 follows from the labelled interval quotient. -/
theorem op9898 : Curated100Frontier9898 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_sequential⟩

/-- TBE-OP-9911 follows from the labelled interval quotient. -/
theorem op9911 : Curated100Frontier9911 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid,
      no_sequential⟩

/-- TBE-OP-10005 follows from the labelled interval quotient. -/
theorem op10005 : Curated100Frontier10005 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_radial⟩

/-- TBE-OP-10199 follows from the labelled interval quotient. -/
theorem op10199 : Curated100Frontier10199 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_hp⟩

/-- TBE-OP-10260 follows from the labelled interval quotient. -/
theorem op10260 : Curated100Frontier10260 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid, no_hp⟩

/-- TBE-OP-10723 follows from the labelled interval quotient. -/
theorem op10723 : Curated100Frontier10723 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_cn⟩

/-- TBE-OP-10784 follows from the labelled interval quotient. -/
theorem op10784 : Curated100Frontier10784 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid, no_cn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6663

end

end _Consolidated_004

-- Source: TbeOp6680.lean
section _Consolidated_005

/-!
# Paths and local arc connectedness without injective convergent sequences

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6680

open FrontierMined Set

attribute [local instance] kcSpace_of_t2Space paracompactSpace_of_pseudoMetrizableSpace

/-- TBE-OP-6680. A locally arc-connected space without injective convergent sequences
is discrete, so compact subsets are finite. -/
theorem op6680 : ¬ Curated100Frontier6680 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- TBE-OP-7405. A locally arc-connected space without injective convergent sequences
is discrete, so perfect normality holds. -/
theorem op7405 : ¬ Curated100Frontier7405 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7517. A locally arc-connected space without injective convergent sequences
is discrete, so complete regularity holds. -/
theorem op7517 : ¬ Curated100Frontier7517 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7520. A locally arc-connected space without injective convergent sequences
is discrete, so the singleton cover gives point-star refinements. -/
theorem op7520 : ¬ Curated100Frontier7520 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7521. A locally arc-connected space without injective convergent sequences
is discrete, so every subspace is paracompact. -/
theorem op7521 : ¬ Curated100Frontier7521 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h ⟨fun _ ↦ inferInstance⟩

/-- TBE-OP-7648. A locally arc-connected space without injective convergent sequences
is discrete, so paracompactness holds. -/
theorem op7648 : ¬ Curated100Frontier7648 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7649. A locally arc-connected space without injective convergent sequences
is discrete, so regularity holds. -/
theorem op7649 : ¬ Curated100Frontier7649 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7661. A locally arc-connected space without injective convergent sequences
is discrete, so sobriety holds. -/
theorem op7661 : ¬ Curated100Frontier7661 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h soberSpace_of_t2Space

/-- TBE-OP-7796. A locally arc-connected space without injective convergent sequences
is discrete, so countable paracompactness holds. -/
theorem op7796 : ¬ Curated100Frontier7796 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7803. A locally arc-connected space without injective convergent sequences
is discrete, so metacompactness holds. -/
theorem op7803 : ¬ Curated100Frontier7803 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7813. A locally arc-connected space without injective convergent sequences
is discrete, so complete normality holds. -/
theorem op7813 : ¬ Curated100Frontier7813 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7816. A locally arc-connected space without injective convergent sequences
is discrete, so local compactness holds. -/
theorem op7816 : ¬ Curated100Frontier7816 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7928. A locally arc-connected space without injective convergent sequences
is discrete, so there can be no copy of βℕ. -/
theorem op7928 : ¬ Curated100Frontier7928 := by
  rintro ⟨X, t, hb, ha, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact SizeTwoGapResolutions.not_anticompactSpace_of_containsBetaNat (X := X)
    ⟨fun _ h ↦ h.finite_of_discrete⟩

/-- TBE-OP-7932. A locally arc-connected space without injective convergent sequences
is discrete, so countable metacompactness holds. -/
theorem op7932 : ¬ Curated100Frontier7932 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7934. A locally arc-connected space without injective convergent sequences
is discrete, so the specialisation order gives a d-space. -/
theorem op7934 : ¬ Curated100Frontier7934 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h dSpace_of_t1Space

/-- TBE-OP-7938. A locally arc-connected space without injective convergent sequences
is discrete, so tightness is countable. -/
theorem op7938 : ¬ Curated100Frontier7938 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h CompactHausdorff.sequential_countablyTight

/-- TBE-OP-7941. A locally arc-connected space without injective convergent sequences
is discrete, so every point has an open neighbourhood with compact closure. -/
theorem op7941 : ¬ Curated100Frontier7941 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h LocallyRelativelyCompactSpace.of_weaklyLocallyCompactSpace_of_r1Space

/-- TBE-OP-7942. A locally arc-connected space without injective convergent sequences
is discrete, so countable intersections of open sets are open. -/
theorem op7942 : ¬ Curated100Frontier7942 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-7943. A locally arc-connected space without injective convergent sequences
is discrete, so singletons witness radiality. -/
theorem op7943 : ¬ Curated100Frontier7943 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h CompactHausdorff.frechetUrysohn_radial

/-- TBE-OP-8082. A locally arc-connected space without injective convergent sequences
is discrete, so well-filteredness holds. -/
theorem op8082 : ¬ Curated100Frontier8082 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h wellFilteredSpace_of_kcSpace

/-- TBE-OP-8089. A locally arc-connected space without injective convergent sequences
is discrete, so compact saturated sets have compact intersections. -/
theorem op8089 : ¬ Curated100Frontier8089 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h coherentSpace_of_kcSpace

/-- TBE-OP-8094. A locally arc-connected space without injective convergent sequences
is discrete, so normality holds. -/
theorem op8094 : ¬ Curated100Frontier8094 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8095. A locally arc-connected space without injective convergent sequences
is discrete, so semiregularity holds. -/
theorem op8095 : ¬ Curated100Frontier8095 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8103. A locally arc-connected space without injective convergent sequences
is discrete, so the space is T₀. -/
theorem op8103 : ¬ Curated100Frontier8103 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8104. A locally arc-connected space without injective convergent sequences
is discrete, so every point has a compact neighbourhood. -/
theorem op8104 : ¬ Curated100Frontier8104 := by
  rintro ⟨X, t, ha, hn, h⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8109. A locally arc-connected space without injective convergent sequences
is discrete, so the Baire property holds. -/
theorem op8109 : ¬ Curated100Frontier8109 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8110. A locally arc-connected space without injective convergent sequences
is discrete, so core compactness holds. -/
theorem op8110 : ¬ Curated100Frontier8110 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h coreCompactSpace_of_locallyCompactSpace

/-- TBE-OP-8119. A locally arc-connected space without injective convergent sequences
is discrete, so the identity witnesses countable dense homogeneity. -/
theorem op8119 : ¬ Curated100Frontier8119 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h PolishSpaces.countableDenseHomogeneous_of_discrete

/-- TBE-OP-8122. A locally arc-connected space without injective convergent sequences
is discrete, so the closure of every open set is open. -/
theorem op8122 : ¬ Curated100Frontier8122 := by
  rintro ⟨X, t, ha, h, hn⟩
  have := discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-8943. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op8943 : ¬ Curated100Frontier8943 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9011. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9011 : ¬ Curated100Frontier9011 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9180. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9180 : ¬ Curated100Frontier9180 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9262. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9262 : ¬ Curated100Frontier9262 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9269. Anticompactness forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9269 : ¬ Curated100Frontier9269 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9556. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9556 : ¬ Curated100Frontier9556 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9589. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9589 : ¬ Curated100Frontier9589 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9734. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9734 : ¬ Curated100Frontier9734 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9827. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op9827 : ¬ Curated100Frontier9827 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-9894. Absence of injective convergent sequences forces paths to have finite image,
which gives pseudocompactness by path connectedness. -/
theorem op9894 : ¬ Curated100Frontier9894 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-10058. Anticompactness forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op10058 : ¬ Curated100Frontier10058 := by
  rintro ⟨X, t, ha, hc, h⟩
  have hn := not_hasNontrivialConvergentSequence_of_anticompactSpace (X := X)
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

/-- TBE-OP-10080. Absence of injective convergent sequences forces paths to have finite image,
which gives strong connectedness by path connectedness. -/
theorem op10080 : ¬ Curated100Frontier10080 := by
  rintro ⟨X, t, hc, hn, h⟩
  have := stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence hn
  exact h inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp6680

end

end _Consolidated_005

-- Source: TbeOp6700/PlankFacts.lean
section _Consolidated_006

/-!
# Further properties of the wedge with the bouquet over the deleted plank

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts

open FrontierMined ListWedge

private theorem has_biconnected : BiconnectedSpace Plank := by
  have := Plank.hasDispersionPoint
  exact inferInstance

private theorem no_stronglyConnected : ¬(StronglyConnectedSpace Plank) := by
  intro h
  apply Plank.not_pseudocompactSpace
  exact inferInstance

private theorem no_separable : ¬(SeparableSpace Plank) := by
  intro h
  apply Plank.not_ccc
  exact countableChainCondition_of_separableSpace

private theorem has_countableDenseHomogeneous : CountableDenseHomogeneousSpace Plank :=
  not_separable_countableDenseHomogeneous no_separable

/-- TBE-OP-6888 follows from the wedge with the bouquet over the deleted plank. -/
theorem op6888 : Curated100Frontier6888 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty, no_stronglyConnected⟩

/-- TBE-OP-7168 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7168 : Curated100Frontier7168 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_ccc, Plank.not_fixedPointProperty⟩

/-- TBE-OP-7189 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7189 : Curated100Frontier7189 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty, no_separable⟩

/-- TBE-OP-7191 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7191 : Curated100Frontier7191 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty,
    no_stronglyConnected⟩

/-- TBE-OP-7377 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7377 : Curated100Frontier7377 :=
  ⟨Plank, inferInstance, Plank.hasDispersionPoint, Plank.not_fixedPointProperty,
    Plank.not_pseudocompactSpace⟩

/-- TBE-OP-7736 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7736 : Curated100Frontier7736 :=
  ⟨Plank, inferInstance, has_countableDenseHomogeneous, Plank.hasDispersionPoint,
    Plank.not_fixedPointProperty⟩

/-- TBE-OP-7841 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7841 : Curated100Frontier7841 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty, no_separable⟩

/-- TBE-OP-7865 follows from the wedge with the bouquet over the deleted plank. -/
theorem op7865 : Curated100Frontier7865 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_ccc, Plank.not_fixedPointProperty⟩

/-- TBE-OP-8013 follows from the wedge with the bouquet over the deleted plank. -/
theorem op8013 : Curated100Frontier8013 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.not_fixedPointProperty,
    Plank.not_pseudocompactSpace⟩

/-- TBE-OP-8972 follows from the wedge with the bouquet over the deleted plank. -/
theorem op8972 : Curated100Frontier8972 :=
  ⟨Plank, inferInstance, Plank.cardinal_eq_continuum, Plank.hasDispersionPoint,
    Plank.not_fixedPointProperty⟩

/-- TBE-OP-10066 follows from the wedge with the bouquet over the deleted plank. -/
theorem op10066 : Curated100Frontier10066 :=
  ⟨Plank, inferInstance, has_biconnected, Plank.cardinal_eq_continuum,
    Plank.not_fixedPointProperty⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6700.PlankFacts

end

end _Consolidated_006
