/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamAmalgamWitnesses
public import TopologyByExample.Spaces.PolSpace
public import TopologyByExample.Spaces.PolLocalMetric
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.LocalProperties

/-!
# Lipham bouquets with Pol's space as fibre

Pol's space is totally disconnected: its topology is finer than the product topology of the
discrete countable ordinals, which is totally disconnected. It is also first countable (being
locally metrizable), perfectly normal and `T₁`, but not paracompact (it is not even
meta-Lindelöf). Used as the fibre of the product-collar bouquets over the three metric models,
it gives first-countable, perfectly normal, non-paracompact Lipham spaces.

## Main declarations

* `TopologyByExample.LiphamPol.totallyDisconnectedSpace`: Pol's space is totally disconnected.
* `TopologyByExample.LiphamPol.AmalgamPol`, `CountablePol`, `UniformPol`: the bouquets over the
  complete metric amalgam and the countable and uniform metric bridge trees. Their study rows are
  `11111100000011000?1`, `11111100000001000?1` and `11111100000000000?1` (homogeneity is not
  settled).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LiphamPol

open MetricBridge SharpBouquet LiphamBouquet LiphamSharp

/-! ### Pol's space -/

section Pol

/-- The coordinate ordinals carry the discrete topology. -/
local instance levelTopology : TopologicalSpace Pol.Level := ⊥

local instance : DiscreteTopology Pol.Level := ⟨rfl⟩

theorem continuous_coord : Continuous Pol.Space.coord :=
  continuous_iff_le_induced.mpr inf_le_left

/-- Pol's space is totally disconnected: the coordinate map is a continuous injection into a
product of discrete spaces. -/
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace Pol.Space := by
  refine ⟨fun s _ hs ↦ ?_⟩
  have h := isTotallyDisconnected_of_totallyDisconnectedSpace _ _ (subset_univ _)
    (hs.image _ continuous_coord.continuousOn)
  intro x hx y hy
  cases x
  cases y
  exact congrArg Pol.Space.mk (h ⟨_, hx, rfl⟩ ⟨_, hy, rfl⟩)

end Pol

theorem t1Space : T1Space Pol.Space := Pol.perfectlyNormalT1.2

theorem perfectlyNormalSpace : PerfectlyNormalSpace Pol.Space := Pol.perfectlyNormalT1.1

theorem t2Space : T2Space Pol.Space :=
  haveI := t1Space
  haveI := perfectlyNormalSpace
  inferInstance

theorem firstCountableTopology : FirstCountableTopology Pol.Space :=
  haveI := Pol.locallyMetrizable
  LocallyMetrizableSpace.first_countable

theorem not_paracompactSpace : ¬ParacompactSpace Pol.Space := fun _ ↦
  Pol.not_meta meta_of_metacompact

theorem nonempty : Nonempty Pol.Space := ⟨⟨fun _ ↦ Ordinal.ToType.mk ⟨0, Ordinal.omega_pos 1⟩⟩⟩

attribute [local instance] totallyDisconnectedSpace t1Space perfectlyNormalSpace t2Space
  firstCountableTopology nonempty

/-! ### The bouquets -/

/-- The product-collar bouquet of the complete metric amalgam over Pol's space. -/
abbrev AmalgamPol := LiphamAmalgam.Over Pol.Space

/-- The product-collar bouquet of the countable metric bridge tree over Pol's space. -/
abbrev CountablePol := SharpCountablePlain Pol.Space

/-- The product-collar bouquet of the uniform metric bridge tree over Pol's space. -/
abbrev UniformPol := SharpUniformPlain Pol.Space

namespace AmalgamPol

theorem nontrivial : Nontrivial AmalgamPol := LiphamAmalgam.nontrivial _

theorem t1Space : T1Space AmalgamPol := LiphamAmalgam.t1Space _

theorem biconnectedSpace : BiconnectedSpace AmalgamPol := LiphamAmalgam.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint AmalgamPol :=
  LiphamAmalgam.not_hasDispersionPoint _

theorem t2Space : T2Space AmalgamPol := LiphamAmalgam.t2Space _

theorem firstCountableTopology : FirstCountableTopology AmalgamPol :=
  (LiphamAmalgam.firstCountable_iff _).mp inferInstance

theorem perfectlyNormalSpace : PerfectlyNormalSpace AmalgamPol :=
  (LiphamAmalgam.perfectlyNormal_iff _).mp inferInstance

theorem normalSpace : NormalSpace AmalgamPol :=
  haveI := t1Space
  haveI := perfectlyNormalSpace
  inferInstance

theorem regularSpace : RegularSpace AmalgamPol :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace AmalgamPol :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace AmalgamPol :=
  LiphamAmalgam.not_paracompactSpace _ LiphamPol.not_paracompactSpace

theorem not_metrizableSpace : ¬MetrizableSpace AmalgamPol := fun _ ↦
  letI := metrizableSpaceMetric AmalgamPol
  not_paracompactSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace AmalgamPol :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_separableSpace : ¬SeparableSpace AmalgamPol := LiphamAmalgam.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology AmalgamPol := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace AmalgamPol := LiphamAmalgam.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace AmalgamPol := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace AmalgamPol := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AmalgamPol :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace AmalgamPol :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem baireSpace : BaireSpace AmalgamPol := LiphamAmalgam.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet AmalgamPol :=
  LiphamAmalgam.hasCountableDispersionSet _

end AmalgamPol

namespace CountablePol

theorem nontrivial : Nontrivial CountablePol := LiphamSharp.nontrivial _

theorem t1Space : T1Space CountablePol := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace CountablePol := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint CountablePol :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space CountablePol := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology CountablePol :=
  (sharpPlain_first _).mp inferInstance

theorem perfectlyNormalSpace : PerfectlyNormalSpace CountablePol :=
  (sharpPlain_perfect false _).mp inferInstance

theorem normalSpace : NormalSpace CountablePol :=
  haveI := t1Space
  haveI := perfectlyNormalSpace
  inferInstance

theorem regularSpace : RegularSpace CountablePol :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace CountablePol :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace CountablePol :=
  LiphamSharp.not_paracompactSpace _ LiphamPol.not_paracompactSpace

theorem not_metrizableSpace : ¬MetrizableSpace CountablePol := fun _ ↦
  letI := metrizableSpaceMetric CountablePol
  not_paracompactSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace CountablePol :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_separableSpace : ¬SeparableSpace CountablePol := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology CountablePol := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace CountablePol := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace CountablePol := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace CountablePol := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace CountablePol :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace CountablePol :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_baireSpace : ¬BaireSpace CountablePol := LiphamSharp.not_baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet CountablePol :=
  frame_countableDispersion _ false _

end CountablePol

namespace UniformPol

theorem nontrivial : Nontrivial UniformPol := LiphamSharp.nontrivial _

theorem t1Space : T1Space UniformPol := sharpPlain_t1 false _

theorem biconnectedSpace : BiconnectedSpace UniformPol := frame_biconnected _ false _

theorem not_hasDispersionPoint : ¬HasDispersionPoint UniformPol :=
  sharpPlain_noPoint false _

theorem t2Space : T2Space UniformPol := sharpPlain_t2 false _

theorem firstCountableTopology : FirstCountableTopology UniformPol :=
  (sharpPlain_first _).mp inferInstance

theorem perfectlyNormalSpace : PerfectlyNormalSpace UniformPol :=
  (sharpPlain_perfect false _).mp inferInstance

theorem normalSpace : NormalSpace UniformPol :=
  haveI := t1Space
  haveI := perfectlyNormalSpace
  inferInstance

theorem regularSpace : RegularSpace UniformPol :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace UniformPol :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace UniformPol :=
  LiphamSharp.not_paracompactSpace _ LiphamPol.not_paracompactSpace

theorem not_metrizableSpace : ¬MetrizableSpace UniformPol := fun _ ↦
  letI := metrizableSpaceMetric UniformPol
  not_paracompactSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UniformPol :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_separableSpace : ¬SeparableSpace UniformPol := LiphamSharp.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology UniformPol := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace UniformPol := sharpPlain_notLindelof false _

theorem not_compactSpace : ¬CompactSpace UniformPol := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UniformPol := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace UniformPol :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace UniformPol :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_baireSpace : ¬BaireSpace UniformPol := LiphamSharp.not_baireSpace _

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet UniformPol :=
  sharpUniformPlain_noCountable false _

end UniformPol

end TopologyByExample.LiphamPol
