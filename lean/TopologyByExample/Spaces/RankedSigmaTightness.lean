/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaTraces
public import TopologyByExample.Cardinals.Basic

/-!
# The tightness imposed by a large support

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {I : Type} {F : Set (Set I)}

/-- At most continuum many witnesses suffice when all supports have size at most continuum. -/
theorem tightness_le (hs : ∀ S ∈ F, #S ≤ 𝔠) : Cardinals.tightness (Row F) ≤ 𝔠 := by
  apply (Cardinals.tightness_le_iff aleph0_le_continuum).mpr
  intro D x hx
  obtain ⟨M, B, hb, hsB, hr⟩ := trace_hull (fun y : D ↦ y.val.val)
    (fun y : D ↦ y.val.val ∪ x.val) (fun y ↦ union_le (hs _ y.val.mem) (hs _ x.mem))
  refine ⟨Subtype.val '' B, fun _ ⟨y, _, h⟩ ↦ h ▸ y.property, mk_image_le.trans hb,
    mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨K, hk, hK⟩ := RankedP.isOpen_iff.mp ho x hu
  obtain ⟨y, hy, hd⟩ := mem_closure_iff.mp hx _ (box_clopen x hk).isOpen mem_box
  obtain ⟨z, hz, hzy⟩ := hr (K ∩ M) ⟨hk.mono inter_subset_left, inter_subset_right⟩ ⟨y, hd⟩
  refine ⟨z.val, hK ?_, mem_image_of_mem _ hz⟩
  intro i hi
  exact ⟨fun h ↦ (hy i hi).mp ((hzy i ⟨hi, hsB z hz (Or.inl h)⟩).mp h),
    fun h ↦ (hzy i ⟨hi, hsB z hz (Or.inr h)⟩).mpr ((hy i hi).mpr h)⟩

/-- Taking a fixed large support minus countable subsets witnesses the lower bound. -/
theorem tightness_ge {S : Set I} (hs : ∀ T ⊆ S, T ∈ F) :
    #S ≤ Cardinals.tightness (Row F) := by
  let x : Row F := ⟨∅, hs _ (empty_subset _)⟩
  let D := {y : Row F | (S \ y.val).Countable}
  have hx : x ∈ closure D := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨K, hk, hK⟩ := RankedP.isOpen_iff.mp ho x hu
    let y : Row F := ⟨S \ K, hs _ sdiff_subset⟩
    refine ⟨y, hK ?_, hk.mono ?_⟩
    · exact fun _ h ↦ ⟨fun hy ↦ (hy.2 h).elim, fun he ↦ he.elim⟩
    exact fun i hi ↦ Classical.byContradiction fun hn ↦ hi.2 ⟨hi.1, hn⟩
  have h := Cardinals.aleph0_le_tightness (Row F)
  obtain ⟨B, hd, hb, hc⟩ := (Cardinals.tightness_le_iff h).mp le_rfl D x hx
  have hsub : S ⊆ ⋃ y : B, S \ y.val.val := by
    intro i hi
    obtain ⟨y, hy, hyB⟩ := mem_closure_iff.mp hc _ (box_clopen x (countable_singleton i)).isOpen
      mem_box
    exact mem_iUnion.mpr ⟨⟨y, hyB⟩, hi, fun h' ↦ (hy i rfl).mp h'⟩
  apply (mk_le_mk_of_subset hsub).trans
  apply (mk_iUnion_le _).trans
  exact (mul_le_mul' hb (ciSup_le' fun y : B ↦
    (le_aleph0_iff_set_countable.mpr (hd y.property)).trans h)).trans_eq (mul_eq_self h)

end TopologyByExample.RankedSigma
