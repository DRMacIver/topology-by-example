/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoherentAlexandrovProduct

/-!
# Coherent products with a KC factor

Any limit of an ultrafilter projected from a compact set to a KC space lifts to
a limit on the original compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A limit in a KC space lifts along any continuous map on a compact set. -/
theorem lift_limit_of_kc [KCSpace X] {g : Y → X} (hg : Continuous g)
    {K : Set Y} (hk : IsCompact K) {f : Ultrafilter Y} (hf : K ∈ f)
    {x : X} (hx : Tendsto g f.toFilter (𝓝 x)) :
    ∃ y ∈ K, g y = x ∧ f.toFilter ≤ 𝓝 y := by
  by_contra! h
  let I := {U : Set Y // IsOpen U ∧ U ∉ f}
  have hc := hk.inter_right ((KCSpace.isClosed_of_isCompact {x} isCompact_singleton).preimage hg)
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover (fun u : I ↦ u.val) (fun u ↦ u.prop.1) (by
    rintro y ⟨hy, he⟩
    have hn := h y hy he
    rw [le_nhds_iff] at hn
    push Not at hn
    obtain ⟨U, hu, ho, hn⟩ := hn
    exact mem_iUnion.mpr ⟨⟨U, ho, hn⟩, hu⟩)
  let D := ⋃ u ∈ (t : Set I), u.val
  have ho : IsOpen D := isOpen_biUnion fun u _ ↦ u.prop.1
  have hd : Dᶜ ∈ f.toFilter := by
    unfold D
    rw [compl_iUnion₂, Filter.biInter_mem t.finite_toSet]
    exact fun u _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr u.prop.2
  have hcl := KCSpace.isClosed_of_isCompact _ ((hk.inter_right ho.isClosed_compl).image hg)
  obtain ⟨y, ⟨hy, hn⟩, he⟩ := hcl.mem_of_tendsto hx
    (eventually_of_mem (inter_mem hf hd) fun y hy ↦ ⟨y, hy, rfl⟩)
  exact hn (ht ⟨hy, he⟩)

/-- A KC left factor and a coherent Alexandrov right factor have coherent product. -/
theorem coherentSpace_prod_of_kc_alexandrov [KCSpace X] [AlexandrovDiscrete Y]
    [CoherentSpace Y] : CoherentSpace (X × Y) := by
  refine ⟨fun K L hk sk hl sl ↦ isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_⟩
  obtain ⟨⟨x, b⟩, ha, hfa⟩ :=
    hk.ultrafilter_le_nhds f (hf.trans (principal_mono.mpr inter_subset_left))
  have hx := (continuous_fst.tendsto (x, b)).mono_left hfa
  obtain ⟨⟨c, d⟩, hc, he, hfc⟩ := lift_limit_of_kc continuous_fst hl
    (mem_of_superset (le_principal_iff.mp hf) inter_subset_right) hx
  change c = x at he
  subst c
  have mem (y : Y) : saturation {y} ∈ 𝓝 y :=
    (show IsOpen (saturation {y}) from isOpen_sInter fun _ hu ↦ hu.1).mem_nhds
      (mem_saturation_singleton _)
  have hbd := CoherentSpace.isCompact_inter _ _
    (isCompact_saturation_singleton b) (isSaturated_saturation _)
    (isCompact_saturation_singleton d) (isSaturated_saturation _)
  obtain ⟨y, ⟨hyb, hyd⟩, hy⟩ := hbd.ultrafilter_le_nhds (f.map Prod.snd)
    (le_principal_iff.mpr (inter_mem
      (hfa (continuous_snd.continuousAt.preimage_mem_nhds (mem b)))
      (hfc (continuous_snd.continuousAt.preimage_mem_nhds (mem d)))))
  rw [saturation_singleton_eq, mem_ofPred, specLE_iff_specializes] at hyb hyd
  refine ⟨(x, y), ⟨isSaturated_iff_forall_specLE.mp sk _ ha _ ?_,
    isSaturated_iff_forall_specLE.mp sl _ hc _ ?_⟩, ?_⟩
  · exact specLE_iff_specializes.mpr (specializes_prod.mpr ⟨specializes_refl _, hyb⟩)
  · exact specLE_iff_specializes.mpr (specializes_prod.mpr ⟨specializes_refl _, hyd⟩)
  have ht : Tendsto Prod.fst f.toFilter (𝓝 x) := hx
  have hu : Tendsto Prod.snd f.toFilter (𝓝 y) := hy
  exact tendsto_id'.mp (ht.prodMk_nhds hu)

/-- A coherent Alexandrov left factor and a KC right factor have coherent product. -/
theorem coherentSpace_prod_of_alexandrov_kc [AlexandrovDiscrete X] [CoherentSpace X]
    [KCSpace Y] : CoherentSpace (X × Y) :=
  (Homeomorph.coherentSpace_iff (_root_.Homeomorph.prodComm X Y)).mpr
    coherentSpace_prod_of_kc_alexandrov

end TopologyByExample
