/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.LiphamAmalgamWitnesses
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Spaces.AlexandroffPlank
public import TopologyByExample.Theorems.SharpBouquetSeparation

/-!
# Baire Lipham port bouquets over the complete metric amalgam

Taking as ports of the complete metric amalgam its core together with one point outside it, the
port bouquet `PortBouquet.Space` replaces that extra point by a totally disconnected fibre `B`,
attaching a copy of the amalgam at every point of `B` and identifying all copies along the core.
For an infinite `T₁` fibre the bouquet is not first countable at the shared ports, while its other
points have metrizable neighbourhoods; so it is not homogeneous. We record the values of the
study properties for the fibres `OmegaOne`, its one-point compactification, Bing's Example H and
the discrete natural numbers:
each bouquet is a nondegenerate `T₁` biconnected normal space without a dispersion point, not
first countable, not separable, not Lindelöf, a Baire space, not locally connected, not
homogeneous, countable dense homogeneous and with a countable dispersion set; perfect normality
and paracompactness follow the fibre.

## Main declarations

* `TopologyByExample.LiphamPort.not_isCountablyGenerated_nhds_shared`: an infinite fibre makes
  the bouquet fail to be first countable at each shared port.
* `TopologyByExample.LiphamPort.baireSpace`: the bouquet is a Baire space.
* The four witnesses `PortOmegaOne`, `PortOmegaOnePlusOne`, `PortBing` and `PortNaturals`, each
  with one declaration per property value.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.LiphamPort

open PortBouquet LiphamAmalgam LiphamDoubled LiphamSharp

/-- The port bouquet over `B` of copies of the amalgam, attached at `LiphamAmalgam.port`. -/
abbrev Over (B : Type) := PortBouquet.Space B LiphamAmalgam.port

theorem ports_infinite : ports.Infinite :=
  (infinite_range_of_injective (MetricAmalgam.isometry_core _ _).injective).mono
    (subset_insert _ _)

section General

variable (B : Type) [TopologicalSpace B]

theorem biconnectedSpace_and [Nonempty B] [TotallyDisconnectedSpace B] :
    BiconnectedSpace (Over B) ∧ ¬HasDispersionPoint (Over B) :=
  biconnected_no_dispersion B port ports_closed ports_infinite
    (fun f hf ↦ (MetricZFC.Complete.isConnected_compl_finite MetricZFC.plan f hf).isPreconnected)
    ports_intersection

theorem t1Space [T1Space B] : T1Space (Over B) := PortAdjunction.t1Space ports_closed

theorem normalSpace [NormalSpace B] : NormalSpace (Over B) := by
  let : NormalSpace (B ⊕ Other port) := normalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact PortAdjunction.normalSpace ports_closed

theorem t2Space [NormalSpace B] [T1Space B] : T2Space (Over B) := by
  let := normalSpace B
  let := t1Space B
  infer_instance

theorem perfectlyNormalSpace [PerfectlyNormalSpace B] : PerfectlyNormalSpace (Over B) := by
  let : PerfectlyNormalSpace (B ⊕ Other port) :=
    perfectlyNormalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact PortAdjunction.perfectlyNormalSpace ports_closed

theorem paracompactSpace [ParacompactSpace B] [NormalSpace B] : ParacompactSpace (Over B) := by
  let : NormalSpace (B ⊕ Other port) := normalSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  let : ParacompactSpace (B ⊕ Other port) :=
    paracompactSpace_sum_iff.mpr ⟨inferInstance, paracompactSpace_of_pseudoMetrizableSpace⟩
  exact PortAdjunction.paracompactSpace ports_closed

theorem not_perfectlyNormalSpace (h : ¬PerfectlyNormalSpace B) :
    ¬PerfectlyNormalSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port ports_closed).isInducing.perfectlyNormalSpace

theorem not_paracompactSpace (h : ¬ParacompactSpace B) : ¬ParacompactSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port ports_closed).paracompactSpace

/-- With infinitely many copies, a shared port has no countable neighbourhood base
(`PortBouquet.not_isCountablyGenerated_nhds_shared`, since the ports are closed and nowhere
dense in the amalgam). -/
theorem not_isCountablyGenerated_nhds_shared [Infinite B] (q : Other port) :
    ¬(𝓝 (shared B port q)).IsCountablyGenerated :=
  PortBouquet.not_isCountablyGenerated_nhds_shared B port q fun _ hV hq ↦
    exists_notMem_of_isOpen ports_closed not_isOpen_singleton hV hq

theorem not_firstCountableTopology [Infinite B] : ¬FirstCountableTopology (Over B) := fun _ ↦
  not_isCountablyGenerated_nhds_shared B secondPort inferInstance

theorem isOpenMap_copy (b : B) :
    IsOpenMap fun z : (portsᶜ : Set Model) ↦ copy B port b z.val := by
  have hPo : IsOpen portsᶜ := (ports_closed _ Subset.rfl).isOpen_compl
  intro t ht
  rw [show (fun z : (portsᶜ : Set Model) ↦ copy B port b z.val) '' t =
    copy B port b '' (Subtype.val '' t) by rw [← image_comp]; rfl]
  exact PortAdjunction.open_copy b (hPo.isOpenMap_subtypeVal t ht) (by
    rintro _ ⟨z, -, rfl⟩
    exact z.property)

/-- A point off the ports of a copy has a countable neighbourhood base and a shared port has
none, so the bouquet is not homogeneous (`PortBouquet.not_homogeneousSpace`). -/
theorem not_homogeneousSpace [Infinite B] : ¬HomogeneousSpace (Over B) :=
  PortBouquet.not_homogeneousSpace B port (ports_closed _ Subset.rfl) secondPort
    (fun _ hV hq ↦ exists_notMem_of_isOpen ports_closed not_isOpen_singleton hV hq)
    exists_notMem.choose_spec

omit [TopologicalSpace B] in
theorem surjective_project [Nonempty B] : Function.Surjective (project B port) :=
  fun y ↦ ⟨_, project_copy B port (Classical.arbitrary B) y⟩

theorem not_separableSpace [Nonempty B] : ¬SeparableSpace (Over B) := fun _ ↦
  MetricZFC.amalgam_not_separable
    ((surjective_project B).denseRange.separableSpace (continuous_project B port))

theorem not_lindelofSpace [Nonempty B] : ¬LindelofSpace (Over B) := by
  intro _
  apply amalgam_not_lindelofSpace
  rw [← isLindelof_univ_iff, ← (surjective_project B).range_eq, ← image_univ]
  exact isLindelof_univ.image (continuous_project B port)

/-- The bouquet is a Baire space: the copies of the complement of the ports are open subspaces
homeomorphic to an open subset of a complete metric space, and they are dense. -/
theorem baireSpace [Nonempty B] : BaireSpace (Over B) := by
  have hPo : IsOpen portsᶜ := (ports_closed _ Subset.rfl).isOpen_compl
  have : BaireSpace (portsᶜ : Set Model) := hPo.baireSpace
  refine baireSpace_of_dense_iUnion_range (fun b (z : (portsᶜ : Set Model)) ↦ copy B port b z.val)
    (fun b ↦ (PortAdjunction.continuous_copy b).comp continuous_subtypeVal)
    (isOpenMap_copy B) ?_
  refine dense_iff_inter_open.mpr fun O hO ⟨x, hx⟩ ↦ ?_
  obtain ⟨b, y, rfl⟩ := exists_copy B port x
  obtain ⟨z, hzO, hzP⟩ := exists_notMem_of_isOpen ports_closed not_isOpen_singleton
    (hO.preimage (PortAdjunction.continuous_copy b)) (show y ∈ _ from hx)
  exact ⟨_, hzO, mem_iUnion.mpr ⟨b, ⟨z, hzP⟩, rfl⟩⟩

/-- The bouquet has a countable dispersion set: the shared ports over the core. -/
theorem hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (Over B) := by
  have hD : ∀ k ∈ amalgamCore, (project B port ⁻¹' {k}).Subsingleton := by
    intro k hk x hx y hy
    have hkP : k ∈ ports := mem_insert_of_mem _ hk
    have hne : (⟨k, hkP⟩ : ports) ≠ port := fun h ↦ amalgamPoint_notMem (by
      have := congrArg Subtype.val h
      simp only [port] at this
      rwa [← this])
    let q : Other port := ⟨⟨k, hkP⟩, hne⟩
    exact (eq_shared_of_project_eq B port q hx).trans (eq_shared_of_project_eq B port q hy).symm
  refine hasCountableDispersionSet_of_coreIntersection ?_
    (coreIntersection_of_light (continuous_project B port)
      (isTotallyDisconnected_fiber B port ports_closed) hD amalgam_coreIntersection)
  exact Set.Countable.mono (s₂ := ⋃ k ∈ amalgamCore, project B port ⁻¹' {k})
    (fun x hx ↦ mem_biUnion (x := project B port x) hx rfl)
    (amalgamCore_countable.biUnion fun k hk ↦ (hD k hk).countable)

end General

/-! ### The closed ordinal space -/

attribute [local instance] AlexandroffPlank.totallyDisconnectedSpace_onePoint

/-- The closed ordinal space `[0, ω₁]` is not perfectly normal: it contains `ω₁`. -/
theorem omegaOnePlusOne_not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (OnePoint OmegaOne) :=
  fun _ ↦ OmegaOne.not_perfectlyNormalSpace
    OnePoint.isOpenEmbedding_coe.isInducing.perfectlyNormalSpace

/-! ### The four witnesses -/

/-- The port bouquet of copies of the complete metric amalgam over
the countable ordinals. -/
abbrev PortOmegaOne := Over OmegaOne

/-- The port bouquet of copies of the complete metric amalgam over
the closed ordinal space `[0, ω₁]`. -/
abbrev PortOmegaOnePlusOne := Over (OnePoint OmegaOne)

/-- The port bouquet of copies of the complete metric amalgam over
Bing's Example H. -/
abbrev PortBing := Over BingExampleH.Space

/-- The port bouquet of copies of the complete metric amalgam over
the discrete natural numbers. -/
abbrev PortNaturals := Over ℕ

namespace PortOmegaOne

theorem nontrivial : Nontrivial PortOmegaOne := inferInstance

theorem t1Space : T1Space PortOmegaOne := LiphamPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace PortOmegaOne := (biconnectedSpace_and _).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint PortOmegaOne :=
  (biconnectedSpace_and _).2

theorem normalSpace : NormalSpace PortOmegaOne := LiphamPort.normalSpace _

theorem t2Space : T2Space PortOmegaOne := LiphamPort.t2Space _

theorem regularSpace : RegularSpace PortOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace PortOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology PortOmegaOne :=
  LiphamPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace PortOmegaOne := LiphamPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology PortOmegaOne := fun _ ↦
  not_separableSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace PortOmegaOne := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace PortOmegaOne :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace PortOmegaOne := LiphamPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace PortOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PortOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace PortOmegaOne := LiphamPort.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet PortOmegaOne :=
  LiphamPort.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace PortOmegaOne :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace PortOmegaOne :=
  LiphamPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace PortOmegaOne :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace PortOmegaOne :=
  LiphamPort.not_perfectlyNormalSpace _ OmegaOne.not_perfectlyNormalSpace

theorem not_paracompactSpace : ¬ParacompactSpace PortOmegaOne :=
  LiphamPort.not_paracompactSpace _ omegaOne_not_paracompactSpace

end PortOmegaOne

namespace PortOmegaOnePlusOne

theorem nontrivial : Nontrivial PortOmegaOnePlusOne := inferInstance

theorem t1Space : T1Space PortOmegaOnePlusOne := LiphamPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace PortOmegaOnePlusOne := (biconnectedSpace_and _).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint PortOmegaOnePlusOne :=
  (biconnectedSpace_and _).2

theorem normalSpace : NormalSpace PortOmegaOnePlusOne := LiphamPort.normalSpace _

theorem t2Space : T2Space PortOmegaOnePlusOne := LiphamPort.t2Space _

theorem regularSpace : RegularSpace PortOmegaOnePlusOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace PortOmegaOnePlusOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology PortOmegaOnePlusOne :=
  LiphamPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace PortOmegaOnePlusOne := LiphamPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology PortOmegaOnePlusOne := fun _ ↦
  not_separableSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace PortOmegaOnePlusOne := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace PortOmegaOnePlusOne :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace PortOmegaOnePlusOne := LiphamPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace PortOmegaOnePlusOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PortOmegaOnePlusOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace PortOmegaOnePlusOne := LiphamPort.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet PortOmegaOnePlusOne :=
  LiphamPort.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace PortOmegaOnePlusOne :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace PortOmegaOnePlusOne :=
  LiphamPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace PortOmegaOnePlusOne :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace PortOmegaOnePlusOne :=
  LiphamPort.not_perfectlyNormalSpace _ omegaOnePlusOne_not_perfectlyNormalSpace

theorem paracompactSpace : ParacompactSpace PortOmegaOnePlusOne := LiphamPort.paracompactSpace _

end PortOmegaOnePlusOne

namespace PortBing

theorem nontrivial : Nontrivial PortBing := inferInstance

theorem t1Space : T1Space PortBing := LiphamPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace PortBing := (biconnectedSpace_and _).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint PortBing :=
  (biconnectedSpace_and _).2

theorem normalSpace : NormalSpace PortBing := LiphamPort.normalSpace _

theorem t2Space : T2Space PortBing := LiphamPort.t2Space _

theorem regularSpace : RegularSpace PortBing :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace PortBing :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology PortBing :=
  LiphamPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace PortBing := LiphamPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology PortBing := fun _ ↦
  not_separableSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace PortBing := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace PortBing :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace PortBing := LiphamPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace PortBing := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PortBing := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace PortBing := LiphamPort.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet PortBing :=
  LiphamPort.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace PortBing :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace PortBing :=
  LiphamPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace PortBing :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem perfectlyNormalSpace : PerfectlyNormalSpace PortBing :=
  LiphamPort.perfectlyNormalSpace _

theorem not_paracompactSpace : ¬ParacompactSpace PortBing :=
  LiphamPort.not_paracompactSpace _ BingExampleH.not_paracompactSpace

end PortBing

namespace PortNaturals

theorem nontrivial : Nontrivial PortNaturals := inferInstance

theorem t1Space : T1Space PortNaturals := LiphamPort.t1Space _

theorem biconnectedSpace : BiconnectedSpace PortNaturals := (biconnectedSpace_and _).1

theorem not_hasDispersionPoint : ¬HasDispersionPoint PortNaturals :=
  (biconnectedSpace_and _).2

theorem normalSpace : NormalSpace PortNaturals := LiphamPort.normalSpace _

theorem t2Space : T2Space PortNaturals := LiphamPort.t2Space _

theorem regularSpace : RegularSpace PortNaturals :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace PortNaturals :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_firstCountableTopology : ¬FirstCountableTopology PortNaturals :=
  LiphamPort.not_firstCountableTopology _

theorem not_separableSpace : ¬SeparableSpace PortNaturals := LiphamPort.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology PortNaturals := fun _ ↦
  not_separableSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace PortNaturals := fun _ ↦
  not_firstCountableTopology inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace PortNaturals :=
  fun _ ↦ not_metrizableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace PortNaturals := LiphamPort.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace PortNaturals := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace PortNaturals := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace PortNaturals := LiphamPort.baireSpace _

theorem hasCountableDispersionSet : HasCountableDispersionSet PortNaturals :=
  LiphamPort.hasCountableDispersionSet _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace PortNaturals :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace PortNaturals :=
  LiphamPort.not_homogeneousSpace _

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace PortNaturals :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem perfectlyNormalSpace : PerfectlyNormalSpace PortNaturals :=
  LiphamPort.perfectlyNormalSpace _

theorem paracompactSpace : ParacompactSpace PortNaturals := LiphamPort.paracompactSpace _

end PortNaturals

end TopologyByExample.LiphamPort
