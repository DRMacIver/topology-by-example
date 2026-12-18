/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamSharpWitnesses
public import TopologyByExample.Wip.LiphamDoubledWitnesses

/-!
# First-countable Hausdorff Baire Lipham spaces over the complete metric amalgam

The complete metric amalgam `MetricZFC.Amalgam` has a countable closed discrete core over which
any two nondegenerate connected sets meet. Taking as ports the core together with one point
outside it, the product-collar bouquet `SharpBouquet.Space` attaches a copy of the amalgam at
every point of a totally disconnected fibre `B`, along that extra point. We record the values of
the study properties for the fibres `ArensSquare`, `OmegaOne`, `MichaelLine` and
`SorgenfreyLine`: each bouquet is a nondegenerate `T₁` biconnected space without a dispersion
point, Hausdorff and first countable, not separable, not Lindelöf, a Baire space, not locally
connected, countable dense homogeneous and with a countable dispersion set; the separation axioms
and paracompactness follow the fibre.

## Main declarations

* `TopologyByExample.baireSpace_of_dense_iUnion_range`: a space covered, up to a dense set, by
  the images of open continuous maps from Baire spaces is a Baire space.
* `TopologyByExample.LiphamAmalgam.Over`: the bouquet of copies of the amalgam over `B`.
* `TopologyByExample.LiphamAmalgam.baireSpace`: the bouquet is a Baire space.
* `TopologyByExample.LiphamAmalgam.hasCountableDispersionSet`: the bouquet has a countable
  dispersion set.
* The four witnesses `AmalgamArens`, `AmalgamOmegaOne`, `AmalgamMichael` and
  `AmalgamSorgenfrey`, each with one declaration per property value.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A space in which the union of the ranges of a family of continuous open maps out of Baire
spaces is dense is a Baire space. -/
theorem baireSpace_of_dense_iUnion_range {X ι : Type*} [TopologicalSpace X] {Z : ι → Type*}
    [∀ i, TopologicalSpace (Z i)] [∀ i, BaireSpace (Z i)] (e : ∀ i, Z i → X)
    (hc : ∀ i, Continuous (e i)) (ho : ∀ i, IsOpenMap (e i)) (hd : Dense (⋃ i, range (e i))) :
    BaireSpace X := by
  refine ⟨fun f hof hdf ↦ dense_iff_inter_open.mpr fun O hO hne ↦ ?_⟩
  obtain ⟨_, hxO, hx⟩ := hd.inter_open_nonempty O hO hne
  obtain ⟨i, z, rfl⟩ := mem_iUnion.mp hx
  have hdense : Dense (⋂ n, e i ⁻¹' f n) :=
    dense_iInter_of_isOpen_nat (fun n ↦ (hof n).preimage (hc i)) fun n ↦ (hdf n).preimage (ho i)
  obtain ⟨z', hz'O, hz'⟩ := hdense.inter_open_nonempty (e i ⁻¹' O) (hO.preimage (hc i)) ⟨z, hxO⟩
  exact ⟨e i z', hz'O, mem_iInter.mpr fun n ↦ mem_iInter.mp hz' n⟩

/-- In a space without isolated points, a nonempty open set is not contained in a set all of
whose subsets are closed. -/
theorem exists_notMem_of_isOpen {X : Type*} [TopologicalSpace X] {P : Set X}
    (hP : ∀ s ⊆ P, IsClosed s) (hiso : ∀ x : X, ¬IsOpen ({x} : Set X)) {U : Set X}
    (hU : IsOpen U) {x : X} (hx : x ∈ U) : ∃ y ∈ U, y ∉ P := by
  by_contra! h
  apply hiso x
  have : U ∩ (P \ {x})ᶜ = {x} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr ⟨hx, fun h' ↦ h'.2 rfl⟩)
    by_contra hzx
    exact hz.2 ⟨h z hz.1, hzx⟩
  rw [← this]
  exact hU.inter (hP _ sdiff_subset).isOpen_compl

namespace LiphamAmalgam

open SharpBouquet LiphamDoubled LiphamSharp

/-! ### The ports of the amalgam -/

/-- The complete metric amalgam. -/
abbrev Model := MetricZFC.Amalgam

/-- The ports: the core of the amalgam together with one point outside it. -/
def ports : Set Model := insert amalgamPoint amalgamCore

/-- Every set of core points is closed: distinct core points are at distance one. -/
theorem core_closed : ∀ s ⊆ amalgamCore, IsClosed s := fun s hs ↦
  Metric.isClosed_of_pairwise_le_dist one_pos fun x hx y hy hxy ↦ by
    obtain ⟨k, rfl⟩ := hs hx
    obtain ⟨k', rfl⟩ := hs hy
    rw [(MetricAmalgam.isometry_core _ _).dist_eq,
      MetricAmalgam.DiscreteCore.dist_eq_one fun h : k = k' ↦ hxy (h ▸ rfl)]

theorem ports_closed : ∀ s ⊆ ports, IsClosed s := fun s hs ↦ by
  rw [← inter_union_sdiff s {amalgamPoint}]
  exact (subsingleton_singleton.anti inter_subset_right).isClosed.union
    (core_closed _ fun x hx ↦ (hs hx.1).resolve_left hx.2)

theorem ports_countable : ports.Countable := amalgamCore_countable.insert _

/-- The port at which the fibre is attached. -/
def port : ports := ⟨amalgamPoint, mem_insert _ _⟩

/-- A core point, the second port. -/
def secondPort : PortBouquet.Other port :=
  ⟨⟨MetricAmalgam.core _ _ (Classical.arbitrary _), mem_insert_of_mem _ (mem_range_self _)⟩,
    fun h ↦ amalgamPoint_notMem (by
      have := congrArg Subtype.val h
      simp only [port] at this
      rw [← this]
      exact mem_range_self _)⟩

/-- Any two nondegenerate connected subsets of the amalgam meet at a port other than the
attaching one. -/
theorem ports_intersection (A D : Set Model) (hA : IsPreconnected A) (hD : IsPreconnected D)
    (hAn : ¬A.Subsingleton) (hDn : ¬D.Subsingleton) :
    (A ∩ D ∩ (ports \ {port.val})).Nonempty :=
  (amalgam_coreIntersection A D hA hD hAn hDn).mono fun x (hx : x ∈ A ∩ D ∩ amalgamCore) ↦
    ⟨⟨hx.1.1, hx.1.2⟩, mem_insert_of_mem _ hx.2, fun h ↦ amalgamPoint_notMem (by
      rw [mem_singleton_iff.mp h] at hx
      exact hx.2)⟩

theorem not_isOpen_singleton (y : Model) : ¬IsOpen ({y} : Set Model) :=
  not_isOpen_singleton_of_preconnectedSpace y

theorem exists_notMem : ∃ y : Model, y ∉ ports := exists_notMem_of_forall_isClosed ports_closed

/-! ### The bouquets -/

/-- The product-collar bouquet of copies of the amalgam over `B`, attached at `port`. -/
abbrev Over (B : Type) := SharpBouquet.Space B port secondPort false

section General

variable (B : Type) [TopologicalSpace B]

omit [TopologicalSpace B] in
theorem nontrivial [Nonempty B] : Nontrivial (Over B) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Model
  exact ⟨⟨_, _, fun h ↦ hxy (injective_copy B port secondPort false (Classical.arbitrary B) h)⟩⟩

theorem t1Space [T1Space B] : T1Space (Over B) := SharpBouquet.t1Space B _ _ false ports_closed

theorem t2Space [T2Space B] : T2Space (Over B) := SharpBouquet.t2Space B _ _ false ports_closed

theorem biconnectedSpace [Nonempty B] [TotallyDisconnectedSpace B] :
    BiconnectedSpace (Over B) :=
  SharpBouquet.biconnected B _ _ false ports_closed ports_intersection

/-- A point removed from one copy of the amalgam leaves a connected set, so the bouquet has no
dispersion point. -/
theorem not_hasDispersionPoint [Nonempty B] : ¬HasDispersionPoint (Over B) := by
  intro h
  obtain ⟨w, hw⟩ := h.exists_point
  let c := SharpBouquet.copy B port secondPort false (Classical.arbitrary B)
  have hc := injective_copy B port secondPort false (Classical.arbitrary B)
  have hF : (c ⁻¹' {w}).Finite := (subsingleton_singleton.preimage hc).finite
  have hC := MetricZFC.Complete.isConnected_compl_finite MetricZFC.plan _ hF
  have hs := hw (c '' (c ⁻¹' {w})ᶜ) (by rintro _ ⟨y, hy, rfl⟩ h; exact hy h)
    (hC.isPreconnected.image c (continuous_copy B _ _ false _).continuousOn)
  exact hF.infinite_compl.nontrivial.not_subsingleton (hc.subsingleton_image_iff.mp hs)

theorem firstCountable_iff : FirstCountableTopology B ↔ FirstCountableTopology (Over B) :=
  SharpBouquet.firstCountable_iff B _ _ ports_closed

theorem completelyNormal_iff : CompletelyNormalSpace B ↔ CompletelyNormalSpace (Over B) :=
  SharpBouquet.completelyNormal_iff B _ _ false ports_closed

theorem perfectlyNormal_iff : PerfectlyNormalSpace B ↔ PerfectlyNormalSpace (Over B) :=
  SharpBouquet.perfectlyNormal_iff B _ _ false ports_closed

theorem normalSpace [ParacompactSpace B] [T2Space B] : NormalSpace (Over B) :=
  SharpBouquet.normalSpace B _ _ false ports_closed

theorem paracompactSpace [ParacompactSpace B] [T2Space B] : ParacompactSpace (Over B) :=
  SharpBouquet.paracompactSpace B _ _ false ports_closed

theorem not_regularSpace (h : ¬RegularSpace B) : ¬RegularSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port secondPort false ports_closed).isInducing.regularSpace

theorem not_paracompactSpace (h : ¬ParacompactSpace B) : ¬ParacompactSpace (Over B) := fun _ ↦
  h (isClosedEmbedding_base B port secondPort false ports_closed).paracompactSpace

theorem not_metrizableSpace (h : ¬MetrizableSpace B) : ¬MetrizableSpace (Over B) :=
  SharpBouquet.notMetrizable B _ _ false ports_closed h

omit [TopologicalSpace B] in
theorem surjective_project [Nonempty B] :
    Function.Surjective (SharpBouquet.project B port secondPort false) :=
  fun y ↦ ⟨_, project_copy B port secondPort false (Classical.arbitrary B) y⟩

/-- The bouquet maps continuously onto the non-separable amalgam. -/
theorem not_separableSpace [Nonempty B] : ¬SeparableSpace (Over B) := fun _ ↦
  MetricZFC.amalgam_not_separable
    ((surjective_project B).denseRange.separableSpace (continuous_project B _ _ false))

/-- The bouquet maps continuously onto the non-Lindelöf amalgam. -/
theorem not_lindelofSpace [Nonempty B] : ¬LindelofSpace (Over B) := by
  intro _
  apply amalgam_not_lindelofSpace
  rw [← isLindelof_univ_iff, ← (surjective_project B).range_eq, ← image_univ]
  exact isLindelof_univ.image (continuous_project B _ _ false)

/-- The bouquet is a Baire space: the copies of the complement of the ports are open subspaces
homeomorphic to an open subset of a complete metric space, and they are dense, since the model
has no isolated points. -/
theorem baireSpace [Nonempty B] : BaireSpace (Over B) := by
  have hPo : IsOpen portsᶜ := (ports_closed _ Subset.rfl).isOpen_compl
  have : BaireSpace (portsᶜ : Set Model) := hPo.baireSpace
  let e : B → (portsᶜ : Set Model) → Over B := fun b y ↦
    SharpBouquet.copy B port secondPort false b y.val
  refine baireSpace_of_dense_iUnion_range e
    (fun b ↦ (continuous_copy B _ _ false b).comp continuous_subtypeVal) (fun b t ht ↦ ?_) ?_
  · rw [show e b '' t = SharpBouquet.copy B port secondPort false b '' (Subtype.val '' t) by
      rw [← image_comp]
      rfl]
    exact open_copy B _ _ false b (hPo.isOpenMap_subtypeVal t ht) (by
      rintro _ ⟨z, -, rfl⟩
      exact z.property)
  · refine dense_iff_inter_open.mpr fun O hO ⟨x, hx⟩ ↦ ?_
    obtain ⟨b, y, rfl⟩ := exists_copy B port secondPort false x
    obtain ⟨z, hzO, hzP⟩ := exists_notMem_of_isOpen ports_closed not_isOpen_singleton
      (hO.preimage (continuous_copy B _ _ false b)) (show y ∈ _ from hx)
    exact ⟨_, hzO, mem_iUnion.mpr ⟨b, ⟨z, hzP⟩, rfl⟩⟩

/-- The bouquet has a countable dispersion set: the shared ports over the core. -/
theorem hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (Over B) := by
  have hD : ∀ k ∈ amalgamCore,
      (SharpBouquet.project B port secondPort false ⁻¹' {k}).Subsingleton := by
    intro k hk x hx y hy
    have hkP : k ∈ ports := mem_insert_of_mem _ hk
    have hne : (⟨k, hkP⟩ : ports) ≠ port := fun h ↦ amalgamPoint_notMem (by
      have := congrArg Subtype.val h
      simp only [port] at this
      rwa [← this])
    let q : PortBouquet.Other port := ⟨⟨k, hkP⟩, hne⟩
    exact (eq_shared_of_project_eq B port secondPort false q hx).trans
      (eq_shared_of_project_eq B port secondPort false q hy).symm
  refine hasCountableDispersionSet_of_coreIntersection ?_
    (coreIntersection_of_light (continuous_project B _ _ false)
      (isTotallyDisconnected_fiber B _ _ false ports_closed) hD amalgam_coreIntersection)
  exact Set.Countable.mono
    (s₂ := ⋃ k ∈ amalgamCore, SharpBouquet.project B port secondPort false ⁻¹' {k})
    (fun x hx ↦ mem_biUnion (x := SharpBouquet.project B port secondPort false x) hx rfl)
    (amalgamCore_countable.biUnion fun k hk ↦ (hD k hk).countable)

/-- If some point of the fibre has no metrizable open neighbourhood, the bouquet is not
homogeneous. -/
theorem not_homogeneousSpace {b : B}
    (hb : ∀ V : Set B, IsOpen V → b ∈ V → ¬MetrizableSpace V) : ¬HomogeneousSpace (Over B) :=
  not_homogeneousSpace_of_notMem B ports_closed exists_notMem.choose_spec hb

end General

/-! ### The four witnesses -/
/-- The bouquet of copies of the complete metric amalgam over the Arens square. -/
abbrev AmalgamArens := Over ArensSquare
/-- The bouquet of copies of the complete metric amalgam over the countable ordinals. -/
abbrev AmalgamOmegaOne := Over OmegaOne
/-- The bouquet of copies of the complete metric amalgam over the Michael line. -/
abbrev AmalgamMichael := Over MichaelLine
/-- The bouquet of copies of the complete metric amalgam over the Sorgenfrey line. -/
abbrev AmalgamSorgenfrey := Over SorgenfreyLine

namespace AmalgamArens

theorem nontrivial : Nontrivial AmalgamArens := LiphamAmalgam.nontrivial _

theorem t1Space : T1Space AmalgamArens := LiphamAmalgam.t1Space _

theorem biconnectedSpace : BiconnectedSpace AmalgamArens := LiphamAmalgam.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint AmalgamArens :=
  LiphamAmalgam.not_hasDispersionPoint _

theorem t2Space : T2Space AmalgamArens := LiphamAmalgam.t2Space _

theorem firstCountableTopology : FirstCountableTopology AmalgamArens :=
  (LiphamAmalgam.firstCountable_iff _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace AmalgamArens := LiphamAmalgam.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology AmalgamArens := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace AmalgamArens := LiphamAmalgam.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace AmalgamArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace AmalgamArens := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace AmalgamArens := LiphamAmalgam.baireSpace _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AmalgamArens :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace AmalgamArens :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet AmalgamArens :=
  LiphamAmalgam.hasCountableDispersionSet _

theorem not_regularSpace : ¬RegularSpace AmalgamArens :=
  LiphamAmalgam.not_regularSpace _ arensSquare_not_regularSpace

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace AmalgamArens := fun _ ↦
  not_regularSpace inferInstance

theorem not_normalSpace : ¬NormalSpace AmalgamArens := fun _ ↦
  haveI := t1Space
  not_regularSpace inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace AmalgamArens := fun _ ↦
  not_normalSpace inferInstance

theorem not_paracompactSpace : ¬ParacompactSpace AmalgamArens := fun _ ↦
  haveI := t2Space
  not_normalSpace inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace AmalgamArens := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace AmalgamArens :=
  fun _ ↦ not_metrizableSpace inferInstance

end AmalgamArens

namespace AmalgamOmegaOne

theorem nontrivial : Nontrivial AmalgamOmegaOne := LiphamAmalgam.nontrivial _

theorem t1Space : T1Space AmalgamOmegaOne := LiphamAmalgam.t1Space _

theorem biconnectedSpace : BiconnectedSpace AmalgamOmegaOne := LiphamAmalgam.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint AmalgamOmegaOne :=
  LiphamAmalgam.not_hasDispersionPoint _

theorem t2Space : T2Space AmalgamOmegaOne := LiphamAmalgam.t2Space _

theorem firstCountableTopology : FirstCountableTopology AmalgamOmegaOne :=
  (LiphamAmalgam.firstCountable_iff _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace AmalgamOmegaOne := LiphamAmalgam.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology AmalgamOmegaOne := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace AmalgamOmegaOne := LiphamAmalgam.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace AmalgamOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace AmalgamOmegaOne := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace AmalgamOmegaOne := LiphamAmalgam.baireSpace _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AmalgamOmegaOne :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace AmalgamOmegaOne :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet AmalgamOmegaOne :=
  LiphamAmalgam.hasCountableDispersionSet _

theorem completelyNormalSpace : CompletelyNormalSpace AmalgamOmegaOne :=
  (LiphamAmalgam.completelyNormal_iff _).mp inferInstance

theorem normalSpace : NormalSpace AmalgamOmegaOne :=
  haveI := completelyNormalSpace
  inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace AmalgamOmegaOne := fun h ↦
  OmegaOne.not_perfectlyNormalSpace ((LiphamAmalgam.perfectlyNormal_iff _).mpr h)

theorem not_paracompactSpace : ¬ParacompactSpace AmalgamOmegaOne :=
  LiphamAmalgam.not_paracompactSpace _ omegaOne_not_paracompactSpace

theorem regularSpace : RegularSpace AmalgamOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace AmalgamOmegaOne :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace AmalgamOmegaOne := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace AmalgamOmegaOne :=
  fun _ ↦ not_metrizableSpace inferInstance

end AmalgamOmegaOne

namespace AmalgamMichael

theorem nontrivial : Nontrivial AmalgamMichael := LiphamAmalgam.nontrivial _

theorem t1Space : T1Space AmalgamMichael := LiphamAmalgam.t1Space _

theorem biconnectedSpace : BiconnectedSpace AmalgamMichael := LiphamAmalgam.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint AmalgamMichael :=
  LiphamAmalgam.not_hasDispersionPoint _

theorem t2Space : T2Space AmalgamMichael := LiphamAmalgam.t2Space _

theorem firstCountableTopology : FirstCountableTopology AmalgamMichael :=
  (LiphamAmalgam.firstCountable_iff _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace AmalgamMichael := LiphamAmalgam.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology AmalgamMichael := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace AmalgamMichael := LiphamAmalgam.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace AmalgamMichael := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace AmalgamMichael := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace AmalgamMichael := LiphamAmalgam.baireSpace _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AmalgamMichael :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace AmalgamMichael :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet AmalgamMichael :=
  LiphamAmalgam.hasCountableDispersionSet _

theorem normalSpace : NormalSpace AmalgamMichael :=
  LiphamAmalgam.normalSpace _

theorem paracompactSpace : ParacompactSpace AmalgamMichael :=
  LiphamAmalgam.paracompactSpace _

theorem regularSpace : RegularSpace AmalgamMichael :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace AmalgamMichael :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace AmalgamMichael := fun h ↦
  MichaelLine.not_perfectlyNormalSpace ((LiphamAmalgam.perfectlyNormal_iff _).mpr h)

theorem not_metrizableSpace : ¬MetrizableSpace AmalgamMichael := fun _ ↦
  not_perfectlyNormalSpace inferInstance

theorem not_homogeneousSpace : ¬HomogeneousSpace AmalgamMichael :=
  LiphamAmalgam.not_homogeneousSpace _ (b := MichaelLine.toReal.symm 0) fun _ hV hb ↦
    michaelLine_not_metrizableSpace_of_mem (by simp) hV hb

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace AmalgamMichael :=
  fun _ ↦ not_metrizableSpace inferInstance

end AmalgamMichael

namespace AmalgamSorgenfrey

theorem nontrivial : Nontrivial AmalgamSorgenfrey := LiphamAmalgam.nontrivial _

theorem t1Space : T1Space AmalgamSorgenfrey := LiphamAmalgam.t1Space _

theorem biconnectedSpace : BiconnectedSpace AmalgamSorgenfrey := LiphamAmalgam.biconnectedSpace _

theorem not_hasDispersionPoint : ¬HasDispersionPoint AmalgamSorgenfrey :=
  LiphamAmalgam.not_hasDispersionPoint _

theorem t2Space : T2Space AmalgamSorgenfrey := LiphamAmalgam.t2Space _

theorem firstCountableTopology : FirstCountableTopology AmalgamSorgenfrey :=
  (LiphamAmalgam.firstCountable_iff _).mp inferInstance

theorem not_separableSpace : ¬SeparableSpace AmalgamSorgenfrey := LiphamAmalgam.not_separableSpace _

theorem not_secondCountableTopology : ¬SecondCountableTopology AmalgamSorgenfrey := fun _ ↦
  not_separableSpace inferInstance

theorem not_lindelofSpace : ¬LindelofSpace AmalgamSorgenfrey := LiphamAmalgam.not_lindelofSpace _

theorem not_compactSpace : ¬CompactSpace AmalgamSorgenfrey := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace AmalgamSorgenfrey := fun _ ↦
  not_lindelofSpace inferInstance

theorem baireSpace : BaireSpace AmalgamSorgenfrey := LiphamAmalgam.baireSpace _

theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace AmalgamSorgenfrey :=
  haveI := t2Space
  haveI := nontrivial
  haveI := biconnectedSpace
  not_locallyConnectedSpace_of_t2Space_of_biconnectedSpace

theorem countableDenseHomogeneousSpace : CountableDenseHomogeneousSpace AmalgamSorgenfrey :=
  not_separable_countableDenseHomogeneous not_separableSpace

theorem hasCountableDispersionSet : HasCountableDispersionSet AmalgamSorgenfrey :=
  LiphamAmalgam.hasCountableDispersionSet _

theorem normalSpace : NormalSpace AmalgamSorgenfrey :=
  haveI := sorgenfreyLine_paracompactSpace
  LiphamAmalgam.normalSpace _

theorem paracompactSpace : ParacompactSpace AmalgamSorgenfrey :=
  haveI := sorgenfreyLine_paracompactSpace
  LiphamAmalgam.paracompactSpace _

theorem regularSpace : RegularSpace AmalgamSorgenfrey :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem completelyRegularSpace : CompletelyRegularSpace AmalgamSorgenfrey :=
  haveI := t1Space
  haveI := normalSpace
  inferInstance

theorem perfectlyNormalSpace : PerfectlyNormalSpace AmalgamSorgenfrey :=
  (LiphamAmalgam.perfectlyNormal_iff _).mp inferInstance

theorem not_metrizableSpace : ¬MetrizableSpace AmalgamSorgenfrey :=
  LiphamAmalgam.not_metrizableSpace _ SorgenfreyLine.not_metrizableSpace

theorem not_homogeneousSpace : ¬HomogeneousSpace AmalgamSorgenfrey :=
  LiphamAmalgam.not_homogeneousSpace _ (b := SorgenfreyLine.toReal.symm 0) fun _ hV hb ↦
    sorgenfreyLine_not_metrizableSpace_of_mem hV hb

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace AmalgamSorgenfrey :=
  fun _ ↦ not_metrizableSpace inferInstance

end AmalgamSorgenfrey

end LiphamAmalgam

end TopologyByExample
