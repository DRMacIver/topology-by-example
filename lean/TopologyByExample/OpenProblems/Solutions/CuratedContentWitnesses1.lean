/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.UltrafilterDiscreteExtension
public import TopologyByExample.Spaces.SequenceLinePreimageInBetaD
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.KleinBottleCDH
public import TopologyByExample.Cardinals.CountableExtent
public import TopologyByExample.Cardinals.StandardStoneDiscrete
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.SizeTwoGapResolutions
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.CWLefschetz
public import TopologyByExample.Theorems.CWTorus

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
