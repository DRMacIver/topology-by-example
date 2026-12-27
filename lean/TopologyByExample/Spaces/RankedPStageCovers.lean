/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedPStageTests
public import TopologyByExample.Spaces.RankedPDegree
public import TopologyByExample.Spaces.RankedPFamily

/-!
# A subcover bound from the sizes of supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedP

open OpenProblems

variable {I R : Type} [LinearOrder R] [WellFoundedLT R] {κ : Cardinal.{0}}
  {F : Set (Set I)}

/-- A stage-by-stage cover argument for a downward closed family. All coordinates
of one truncated support are available at a single stage. -/
theorem coverBound_of_stages (hk : 𝔠 ≤ κ) (hr : #R ≤ κ) (hi : ∀ r : R, #(Iio r) ≤ 𝔠)
    (ht : ∀ S ∈ F, ∀ M, S ∩ M ∈ F)
    (hb : ∀ S ∈ F, ∀ g : S → R, ∃ r, ∀ i, g i < r) : CoverBound (Row F) κ := by
  intro τ U ho hc
  choose f B hsize hrec using record_stage U
  let M := ⋃ r : R, stage f r
  have hS (r : R) : #(before f r) ≤ 𝔠 :=
    family_le (hi r) fun s ↦ stage_bound hi (fun S h ↦ (hsize S h).1) s.val
  refine ⟨⋃ r : R, B (before f r), ?_, fun x ↦ ?_⟩
  · apply (mk_iUnion_le _).trans
    exact (mul_le_mul' hr (ciSup_le' fun r ↦ ((hsize _ (hS r)).2.trans hk))).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans hk))
  let y : Row F := ⟨x.val ∩ M, ht _ x.mem M⟩
  obtain ⟨i, hi'⟩ := hc y
  obtain ⟨K, hk', hK⟩ := isOpen_iff.mp (ho i) _ hi'
  obtain ⟨r, hr⟩ := stage_capture (f := f) (show y.val ⊆ M from inter_subset_right) (hb _ y.mem)
  let S := before f r
  have hlast : S ∪ f S ⊆ M := by
    rw [show S ∪ f S = stage f r from (stage_eq r).symm]
    exact subset_iUnion _ r
  have hp : K ∩ y.val ∈ parts S := ⟨hk'.mono inter_subset_left, inter_subset_right.trans hr⟩
  have hn : (K ∩ S) \ y.val ∈ parts S :=
    ⟨hk'.mono (sdiff_subset.trans inter_subset_left), sdiff_subset.trans inter_subset_right⟩
  obtain ⟨J, hJ, j, hj, _, hd, ht⟩ :=
    hrec S _ hp _ hn _ _ (record_test U hk' hK)
  refine ⟨j, mem_iUnion.mpr ⟨r, hj⟩, ht x (fun _ h ↦ h.2.1) ?_ ?_⟩
  · exact Set.disjoint_left.mpr fun d h hd ↦ h.2 ⟨hd, hlast (Or.inl h.1.2)⟩
  exact Set.disjoint_left.mpr fun d h hx ↦ Set.disjoint_left.mp hd h
    (hr ⟨hx, hlast (Or.inr (hJ h))⟩)

variable (A : Type)

theorem countable_degree_le : topLindelofDegree (Space A .countable) ≤ 𝔠 := by
  apply coverBound_iff.mp
  apply coverBound_of_stages le_rfl omegaOne_le
    (fun r ↦ countable_le (OmegaOne.countable_Iio r))
  · exact fun _ h _ ↦ ⟨h.1.mono inter_subset_left, inter_subset_left.trans h.2⟩
  intro S hs
  have := hs.1.to_subtype
  exact bound_countable

theorem full_degree_le : topLindelofDegree (Space A .full) ≤ Order.succ 𝔠 := by
  apply coverBound_iff.mp
  apply coverBound_of_stages (Order.le_succ _) height_card.le height_segment
  · exact fun _ h _ ↦ ⟨(mk_le_mk_of_subset inter_subset_left).trans h.1,
      inter_subset_left.trans h.2⟩
  exact fun _ h ↦ bound_height h.1

end TopologyByExample.RankedP
