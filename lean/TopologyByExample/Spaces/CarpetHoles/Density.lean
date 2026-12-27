/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetHoles.Domain
import Mathlib.Tactic.Linarith

/-!
# Density and vanishing size of the square holes

Centres of fine ternary cells approximate every point of the open unit square, and
each has a simultaneous middle digit. Only finitely many holes have side length at
least any prescribed positive number.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetHoles

open Metric CarpetPlane CarpetPolygon MengerCells

private theorem large_scale (x : ℝ) : ∃ n : ℕ, ∀ m ≥ n, x < scale m := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt x (by norm_num : (1 : ℝ) < 3)
  exact ⟨n, fun m hm ↦ hn.trans_le (pow_le_pow_right₀ (by norm_num) (Nat.le_succ_of_le hm))⟩

/-- Only finitely many retained squares have side length at least the threshold. -/
theorem finite_large {ε : ℝ} (hε : 0 < ε) :
    {D ∈ holes | ε ≤ 2 * D.r}.Finite := by
  obtain ⟨N, hN⟩ := large_scale (1 / ε)
  let S (n : ℕ) := range fun p : Fin (3 ^ n) × Fin (3 ^ n) ↦ tile n p.1.val p.2.val
  have hs : (⋃ n ∈ Iio N, S n).Finite :=
    (finite_Iio _).biUnion (fun _ _ ↦ finite_range _)
  apply hs.subset
  rintro _ ⟨⟨n, i, j, hi, hj, rfl, _⟩, h⟩
  have hn : n < N := by
    by_contra! h'
    have ht := (div_lt_iff₀ hε).mp (hN n h')
    have he : 2 * (tile n i j).r = 1 / scale n := by
      change 2 * (1 / 2 / scale n) = _
      ring
    rw [he, le_div_iff₀ (scale_pos n)] at h
    linarith
  exact mem_iUnion₂.mpr ⟨n, hn, ⟨⟨i, hi⟩, ⟨j, hj⟩⟩, rfl⟩

private theorem mid_near {ε t : ℝ} {n : ℕ} (ht : 0 ≤ t) (h : 2 < scale n * ε) :
    ∃ i, |mid n i - t| < ε := by
  let i := ⌊t * 3 ^ n⌋₊
  have hl : (i : ℝ) ≤ t * 3 ^ n := Nat.floor_le (by positivity)
  have hu : t * 3 ^ n < (i : ℝ) + 1 := Nat.lt_floor_add_one _
  have hs : t * scale n = t * 3 ^ n * 3 := by rw [scale, pow_succ, mul_assoc]
  refine ⟨i, ?_⟩
  rw [← mul_lt_mul_iff_left₀ (scale_pos n)]
  have he (s : ℝ) : |s| * scale n = |s * scale n| := by
    rw [abs_mul, abs_of_pos (scale_pos n)]
  rw [he, sub_mul, mid, div_mul_cancel₀ _ (scale_pos n).ne', hs, abs_lt]
  constructor <;> linarith

/-- Every nonempty open subset of the open square meets some open hole. -/
theorem dense_holes {U : Set P} (hu : IsOpen U) (hne : U.Nonempty) (hs : U ⊆ outer.hole) :
    ∃ D ∈ holes, (D.hole ∩ U).Nonempty := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨h₁, _, h₂, _⟩ := inside_iff.mp (hs hx)
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (hu.mem_nhds hx)
  obtain ⟨n, hn⟩ := large_scale (2 / ε)
  have h := (div_lt_iff₀ hε).mp (hn n le_rfl)
  obtain ⟨i, hi⟩ := mid_near h₁.le h
  obtain ⟨j, hj⟩ := mid_near h₂.le h
  let D := tile n i j
  have hd : D.c ∈ U := by
    apply hsub
    rw [mem_ball, dist_eq_max]
    exact max_lt hi hj
  obtain ⟨E, he, hv⟩ := first_hole (outer.hole_subset (hs hd)) ⟨n, in_middle D.centre⟩
  exact ⟨E, he, D.c, hv, hd⟩

end TopologyByExample.CarpetHoles
