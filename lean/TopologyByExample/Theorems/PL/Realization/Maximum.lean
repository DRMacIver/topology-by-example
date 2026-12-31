/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Subdivision

/-!
# Deletion of an original vertex after subdivision

The largest barycentric coordinates of a point mark exactly the vertices in
the smallest face of its flag. In particular the open star of an original
vertex in the subdivision is where that vertex alone has largest weight.
The link is where that vertex ties another one for largest weight.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set

variable {V : Type*} [Fintype V] {K : PreAbstractSimplicialComplex V} {i j v : V}

private theorem barycentre_le (s : K.faces) (h : i ∈ s.val → j ∈ s.val) :
    (barycentre s).val i ≤ (barycentre s).val j := by
  by_cases hi : i ∈ s.val
  · rw [barycentre_val, barycentre_val, ite_eq_left hi, ite_eq_left (h hi)]
  · exact (le_of_not_gt ((barycentre_pos s i).not.mpr hi)).trans ((barycentre s).nonneg _)

variable [Fintype K.faces]

/-- Any strict jump in the flag gives a strict jump in the interpolated vertex weights. -/
theorem subdivision_lt_of_mem (w : McCord.Realization K.faces) {s : K.faces}
    (hs : 0 < w.weight s) (hi : i ∉ s.val) (hj : j ∈ s.val) :
    (subdivisionHomeomorph K w).val i < (subdivisionHomeomorph K w).val j := by
  rw [subdivisionHomeomorph_apply, barycentric_val, barycentric_val]
  apply Finset.sum_lt_sum
  · intro t _
    rcases (w.weight_nonneg t).eq_or_lt with h | h
    · rw [← h, zero_mul, zero_mul]
    refine mul_le_mul_of_nonneg_left (barycentre_le t fun hit ↦ ?_) h.le
    rcases w.weight_comparable hs h with hst | hts
    · exact (show s.val ⊆ t.val from hst) hj
    · exact (hi ((show t.val ⊆ s.val from hts) hit)).elim
  · refine ⟨s, Finset.mem_univ _, mul_lt_mul_of_pos_left ?_ hs⟩
    exact (le_of_not_gt ((barycentre_pos s i).not.mpr hi)).trans_lt ((barycentre_pos s j).mpr hj)

/-- A maximal coordinate means membership in every face of the flag. -/
theorem subdivision_max_iff (w : McCord.Realization K.faces) (v : V) :
    (∀ i, (subdivisionHomeomorph K w).val i ≤ (subdivisionHomeomorph K w).val v) ↔
      ∀ s, 0 < w.weight s → v ∈ s.val := by
  constructor
  · intro h s hs
    by_contra hv
    obtain ⟨j, hj⟩ := face_nonempty s.property
    exact (h j).not_gt (subdivision_lt_of_mem w hs hv hj)
  · intro h i
    rw [subdivisionHomeomorph_apply, barycentric_val, barycentric_val]
    refine Finset.sum_le_sum fun s _ ↦ ?_
    rcases (w.weight_nonneg s).eq_or_lt with hs | hs
    · rw [← hs, zero_mul, zero_mul]
    exact mul_le_mul_of_nonneg_left (barycentre_le s fun _ ↦ h s hs) hs.le

/-- The minimal positive face lists all vertices attaining the maximum coordinate. -/
theorem exists_minimal_subdivision_face (w : McCord.Realization K.faces) :
    ∃ s, 0 < w.weight s ∧ ∀ v, v ∈ s.val ↔
      ∀ i, (subdivisionHomeomorph K w).val i ≤ (subdivisionHomeomorph K w).val v := by
  let S := {s : K.faces | 0 < w.weight s}
  obtain ⟨s, hs, hm⟩ := S.toFinite.exists_minimal w.exists_pos_weight
  refine ⟨s, hs, fun v ↦ ?_⟩
  rw [subdivision_max_iff]
  refine ⟨fun hv t ht ↦ ?_, fun h ↦ h s hs⟩
  have h : s ≤ t := (w.weight_comparable hs ht).elim id (hm ht)
  exact (show s.val ⊆ t.val from h) hv

/-- Deleting an original vertex keeps precisely the points where some other
vertex carries at least as much weight. -/
theorem subdivision_deletion_iff (w : McCord.Realization K.faces)
    (a : K.faces) (ha : a.val = {v}) :
    w.weight a = 0 ↔
      ∃ i ≠ v, (subdivisionHomeomorph K w).val v ≤ (subdivisionHomeomorph K w).val i := by
  constructor
  · intro hz
    obtain ⟨s, hs, hm⟩ := exists_minimal_subdivision_face w
    have hn : ¬s.val ⊆ {v} := by
      intro h
      have he : s = a := Subtype.ext
        (((Finset.subset_singleton_iff.mp h).resolve_left
          (face_nonempty s.property).ne_empty).trans ha.symm)
      exact hs.ne' (he.symm ▸ hz)
    obtain ⟨i, hi, hiv⟩ := Finset.not_subset.mp hn
    exact ⟨i, mt Finset.mem_singleton.mpr hiv, (hm i).mp hi v⟩
  · rintro ⟨i, hi, h⟩
    refine (le_of_not_gt fun hp ↦ h.not_gt ?_).antisymm (w.weight_nonneg a)
    exact subdivision_lt_of_mem w hp (by rw [ha]; exact mt Finset.mem_singleton.mp hi)
      (by rw [ha]; exact Finset.mem_singleton_self _)

/-- In the deletion, the upper link of the singleton consists exactly of the
points where the corresponding coordinate is maximal. -/
theorem subdivision_link_iff (w : McCord.Realization K.faces)
    (a : K.faces) (ha : a.val = {v}) (hw : w.weight a = 0) :
    (∀ i, (subdivisionHomeomorph K w).val i ≤ (subdivisionHomeomorph K w).val v) ↔
      ∀ s, 0 < w.weight s → a < s := by
  rw [subdivision_max_iff]
  have h (s : K.faces) : v ∈ s.val ↔ a ≤ s := by
    change _ ↔ a.val ⊆ s.val
    rw [ha, Finset.singleton_subset_iff]
  exact ⟨fun f s hs ↦ lt_of_le_of_ne ((h s).mp (f s hs)) fun he ↦ hs.ne' (he ▸ hw),
    fun f s hs ↦ (h s).mpr (f s hs).le⟩

end TopologyByExample.PL
