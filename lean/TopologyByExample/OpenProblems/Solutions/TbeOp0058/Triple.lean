/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0058.Selection

/-!
# Removing triple intersections

Place three overlapping arcs evenly around a circle, represented by periodic
bands in the real line. To shrink an open triple covering a closed set, select
values on the part where at most two choices are available. Tight bands around
the corresponding centers and the intervening arcs express these constraints.
The selection extends over the remainder where all three choices are available.
Pulling back the three larger bands gives the desired shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0058

variable {X : Type} [MetricSpace X] {U V W Z : Set X}

private def Allowed (U V W : Set X) (x : X) (t : ℝ) : Prop :=
  (x ∈ U ∧ Band (-1) 1 t) ∨ (x ∈ V ∧ Band 9 11 t) ∨ (x ∈ W ∧ Band 19 21 t) ∨
  (x ∈ U ∧ x ∈ V ∧ Band (-1) 11 t) ∨ (x ∈ V ∧ x ∈ W ∧ Band 9 21 t) ∨
  (x ∈ W ∧ x ∈ U ∧ Band 19 31 t)

private theorem open_allowed (hu : IsOpen U) (hv : IsOpen V) (hw : IsOpen W)
    (f : X → ℝ) (hf : Continuous f) : IsOpen {x | Allowed U V W x (f x)} :=
  (hu.inter (open_band (-1) 1 hf)).union <|
    (hv.inter (open_band 9 11 hf)).union <|
    (hw.inter (open_band 19 21 hf)).union <|
    (hu.inter (hv.inter (open_band (-1) 11 hf))).union <|
    (hv.inter (hw.inter (open_band 9 21 hf))).union <|
    hw.inter (hu.inter (open_band 19 31 hf))

omit [MetricSpace X] in
private theorem allowed_spec {x : X} (hx : x ∈ U ∪ V ∪ W) (ht : x ∉ U ∩ V ∩ W) :
    ∃ a b : ℝ, a < b ∧ b - a < 15 ∧ ∀ t, Allowed U V W x t ↔ Band a b t := by
  by_cases hu : x ∈ U <;> by_cases hv : x ∈ V <;> by_cases hw : x ∈ W
  · exact (ht ⟨⟨hu, hv⟩, hw⟩).elim
  · refine ⟨-1, 11, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or, or_false]
    exact ⟨fun h ↦ h.elim (fun h ↦ h.mono le_rfl (by norm_num))
      (fun h ↦ h.elim (fun h ↦ h.mono (by norm_num) le_rfl) id), fun h ↦ .inr (.inr h)⟩
  · refine ⟨19, 31, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or]
    refine ⟨?_, fun h ↦ .inr (.inr h)⟩
    rintro (⟨n, hn, hn'⟩ | h | h)
    · exact ⟨n - 1, by push_cast; linarith, by push_cast; linarith⟩
    · exact h.mono le_rfl (by norm_num)
    · exact h
  · exact ⟨-1, 1, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · refine ⟨9, 21, by norm_num, by norm_num, fun t ↦ ?_⟩
    simp only [Allowed, hu, hv, hw, true_and, false_and, false_or, or_false]
    exact ⟨fun h ↦ h.elim (fun h ↦ h.mono le_rfl (by norm_num))
      (fun h ↦ h.elim (fun h ↦ h.mono (by norm_num) le_rfl) id), fun h ↦ .inr (.inr h)⟩
  · exact ⟨9, 11, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · exact ⟨19, 21, by norm_num, by norm_num, by simp [Allowed, hu, hv, hw]⟩
  · simp [hu, hv, hw] at hx

private theorem band_cover (t : ℝ) : Band (-6) 6 t ∨ Band 4 16 t ∨ Band 14 26 t := by
  let n := ⌊(t + 5) / 30⌋
  have hlo : (n : ℝ) ≤ (t + 5) / 30 := Int.floor_le _
  have hhi : (t + 5) / 30 < n + 1 := Int.lt_floor_add_one _
  by_cases ht : t < 6 + 30 * n
  · exact .inl ⟨n, by linarith, ht⟩
  by_cases ht' : t < 16 + 30 * n
  · exact .inr (.inl ⟨n, by linarith, ht'⟩)
  exact .inr (.inr ⟨n, by linarith, by linarith⟩)

private theorem band_order {t : ℝ} (hu : Band (-6) 6 t) (hv : Band 4 16 t)
    (hw : Band 14 26 t) : False := by
  obtain ⟨i, hi, hi'⟩ := hu
  obtain ⟨j, hj, hj'⟩ := hv
  obtain ⟨k, hk, hk'⟩ := hw
  have hij : i = j := by
    rcases lt_trichotomy i j with h | h | h
    · have : (i : ℝ) + 1 ≤ j := by exact_mod_cast h
      linarith
    · exact h
    · have : (j : ℝ) + 1 ≤ i := by exact_mod_cast h
      linarith
  subst j
  rcases lt_trichotomy i k with h | h | h
  · have : (i : ℝ) + 1 ≤ k := by exact_mod_cast h
    linarith
  · subst k
    linarith
  · have : (k : ℝ) + 1 ≤ i := by exact_mod_cast h
    linarith

omit [MetricSpace X] in
private theorem allowed_cover {x : X} {t : ℝ} (h : Allowed U V W x t) :
    (x ∈ U ∧ Band (-6) 6 t) ∨ (x ∈ V ∧ Band 4 16 t) ∨ (x ∈ W ∧ Band 14 26 t) := by
  rcases h with ⟨hu, h⟩ | ⟨hv, h⟩ | ⟨hw, h⟩ | ⟨hu, hv, n, hn, hn'⟩ |
    ⟨hv, hw, n, hn, hn'⟩ | ⟨hw, hu, n, hn, hn'⟩
  · exact .inl ⟨hu, h.mono (by norm_num) (by norm_num)⟩
  · exact .inr (.inl ⟨hv, h.mono (by norm_num) (by norm_num)⟩)
  · exact .inr (.inr ⟨hw, h.mono (by norm_num) (by norm_num)⟩)
  · by_cases ht : t < 6 + 30 * n
    · exact .inl ⟨hu, n, by linarith, ht⟩
    exact .inr (.inl ⟨hv, n, by linarith, by linarith⟩)
  · by_cases ht : t < 16 + 30 * n
    · exact .inr (.inl ⟨hv, n, by linarith, ht⟩)
    exact .inr (.inr ⟨hw, n, by linarith, by linarith⟩)
  · by_cases ht : t < 26 + 30 * n
    · exact .inr (.inr ⟨hw, n, by linarith, ht⟩)
    exact .inl ⟨hu, n + 1, by push_cast; linarith, by push_cast; linarith⟩

/-- A triple of open sets covering a closed subset of a dendroid can be
shrunk to an open triple still covering that subset and meeting nowhere. -/
theorem shrink_triple (hX : IsDendroid X) (hu : IsOpen U) (hv : IsOpen V)
    (hw : IsOpen W) (hz : IsClosed Z) (hcov : Z ⊆ U ∪ V ∪ W) :
    ∃ A B C : Set X, IsOpen A ∧ IsOpen B ∧ IsOpen C ∧ A ⊆ U ∧ B ⊆ V ∧ C ⊆ W ∧
      Z ⊆ A ∪ B ∪ C ∧ ∀ x ∈ A, x ∈ B → x ∉ C := by
  obtain ⟨f, hf, hs⟩ := periodic_selection hX (hz.sdiff ((hu.inter hv).inter hw))
    (open_allowed hu hv hw) (fun _ hx ↦ allowed_spec (hcov hx.1) hx.2)
  refine ⟨_, _, _, hu.inter (open_band (-6) 6 hf), hv.inter (open_band 4 16 hf),
    hw.inter (open_band 14 26 hf), inter_subset_left, inter_subset_left, inter_subset_left,
    ?_, fun x ha hb hc ↦ band_order ha.2 hb.2 hc.2⟩
  intro x hx
  rw [union_assoc]
  by_cases ht : x ∈ U ∩ V ∩ W
  · rcases band_cover (f x) with h | h | h
    · exact .inl ⟨ht.1.1, h⟩
    · exact .inr (.inl ⟨ht.1.2, h⟩)
    · exact .inr (.inr ⟨ht.2, h⟩)
  exact allowed_cover (hs x ⟨hx, ht⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0058
