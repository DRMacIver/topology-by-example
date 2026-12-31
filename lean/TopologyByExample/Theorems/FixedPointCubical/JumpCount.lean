/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Jump

/-!
# Counting the jumps on a half-line

Add the number of earlier jumps, including the current level.
The resulting two-valued function has equal one-sided limits
everywhere and its two end values must therefore agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Set Filter
open scoped Topology

variable {f : ℝ → Bit} {b c : Bit} {s t u : ℝ} {A : Set ℝ} {p : Prop}

theorem Jump.correct (h : Jump f t (t ∈ A)) (ha : A.Finite) :
    ∃ b : Bit, ∀ᶠ u in 𝓝 t, u ≠ t → f u + ((A ∩ Iic u).ncard : Bit) = b := by
  obtain ⟨b, c, he, hv⟩ := h
  have hh : b + ((A ∩ Iio t).ncard : Bit) = c + ((A ∩ Iic t).ncard : Bit) := by
    by_cases ht : t ∈ A
    · have hn : t ∉ A ∩ Iio t := by simp
      have ht' : A ∩ Iic t = insert t (A ∩ Iio t) := by
        ext z
        simp only [mem_inter_iff, mem_Iic, mem_insert_iff, mem_Iio]
        grind
      have hd := (show ∀ b c : Bit, b ≠ c → b = c + 1 from by decide) b c (he.mpr ht)
      rw [ht', ncard_insert_of_notMem hn (ha.inter_of_left _), Nat.cast_add, Nat.cast_one, hd]
      ac_rfl
    have hb : b = c := by_contra fun hn ↦ ht (he.mp hn)
    have ht' : A ∩ Iic t = A ∩ Iio t := by
      ext z
      simp only [mem_inter_iff, mem_Iic, mem_Iio]
      grind
    rw [ht', hb]
  have h₁ (z : ℝ) (_ : z ∈ A) : ∀ᶠ u in 𝓝 t, (z < t → z < u) ∧ (t < z → u < z) := by
    rcases lt_trichotomy z t with hl | hl | hl
    · exact (lt_mem_nhds hl).mono fun _ hu ↦ ⟨fun _ ↦ hu, fun hn ↦ (hl.asymm hn).elim⟩
    · subst z
      simp
    exact (gt_mem_nhds hl).mono fun _ hu ↦ ⟨fun hn ↦ (hl.asymm hn).elim, fun _ ↦ hu⟩
  refine ⟨b + ((A ∩ Iio t).ncard : Bit), ?_⟩
  filter_upwards [hv, ha.eventually_all.mpr h₁] with u hu hz hn
  rcases lt_or_gt_of_ne hn with ht | ht
  · have ht' : A ∩ Iic u = A ∩ Iio t := by
      ext z
      exact ⟨fun hh ↦ ⟨hh.1, lt_of_le_of_lt hh.2 ht⟩,
        fun hh ↦ ⟨hh.1, ((hz z hh.1).1 hh.2).le⟩⟩
    rw [ht', hu.1 ht]
  have ht' : A ∩ Iic u = A ∩ Iic t := by
    ext z
    exact ⟨fun hh ↦ ⟨hh.1, le_of_not_gt fun ht ↦ ((hz z hh.1).2 ht).not_ge hh.2⟩,
      fun hh ↦ ⟨hh.1, le_trans hh.2 ht.le⟩⟩
  rw [ht', hu.2 ht, hh]

theorem jump_count (ha : A.Finite) (hh : ∀ t ∈ A, s < t)
    (hs : ∀ᶠ u in 𝓝 s, f u = b) (ht : ∀ᶠ u in atTop, f u = c)
    (hj : ∀ t ∈ Ici s, Jump f t (t ∈ A)) : b = c + (A.ncard : Bit) := by
  apply same_sides (f := fun u ↦ f u + ((A ∩ Iic u).ncard : Bit)) _ _
    (fun _ h ↦ (hj _ h).correct ha)
  · filter_upwards [hs, ha.eventually_all.mpr (fun z hz ↦ gt_mem_nhds (hh z hz))]
      with u hu hz
    have he : A ∩ Iic u = ∅ :=
      eq_empty_iff_forall_notMem.mpr fun z he ↦ (hz z he.1).not_ge he.2
    simp [hu, he]
  filter_upwards [ht, ha.eventually_all.mpr (fun z _ ↦ eventually_ge_atTop z)] with u hu hz
  rw [hu, inter_eq_left.mpr (show A ⊆ Iic u from fun z ↦ hz z)]

end TopologyByExample.FixedPointIndex.Cubical
