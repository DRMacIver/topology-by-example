/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.RimSplit
public import TopologyByExample.Theorems.FixedPointCubical.Grid
public import Mathlib.Analysis.Normed.Module.Convex

/-!
# Normalising the parameter shell

The parameter samples have norm between one and five.
Near every point in the middle collar all nearby samples
belong to a common slab.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical.Rim

open Metric Set Filter
open scoped Topology

variable {n : ℤ} {h t : ℝ} {u v : Site} {a b : Pt}

/-- Mesh size matched to the inner side of the rim. -/
structure Scale (n : ℤ) (h : ℝ) : Prop where
  positive : 0 < n
  pos : 0 < h
  small : h < 1
  match_size : n * h = 1

/-- The middle of the parameter shell. -/
def middle : Set Pt := {a | 2 < ‖a‖ ∧ ‖a‖ < 4}

/-- A sample index. -/
abbrev Sample (n : ℤ) := Point n (5 * n)

/-- The parameter location of a sample. -/
def place (h : ℝ) (i : Sample n) : Pt := locate h i.val

theorem scale_exists (ht : 0 < t) : ∃ n h, Scale n h ∧ h < t := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min one_pos ht)
  refine ⟨(n : ℤ) + 1, 1 / ((n : ℝ) + 1), ⟨by omega, by positivity,
    (lt_min_iff.mp hn).1, ?_⟩, (lt_min_iff.mp hn).2⟩
  rw [Int.cast_add, Int.cast_natCast, Int.cast_one]
  field_simp

theorem open_middle : IsOpen middle :=
  (isOpen_lt continuous_const continuous_norm).inter
    (isOpen_lt continuous_norm continuous_const)

namespace Scale

variable (s : Scale n h)

include s

theorem bounds :
    (∀ i, -(5 * n) ≤ u i ∧ u i ≤ 5 * n) ↔ ‖locate h u‖ ≤ 5 := by
  rw [pi_norm_le_iff_of_nonneg (by norm_num : (0 : ℝ) ≤ 5)]
  apply forall_congr'
  intro i
  rw [Real.norm_eq_abs, abs_le, locate,
    show (5 : ℝ) = (↑(5 * n : ℤ) : ℝ) * h by push_cast; rw [mul_assoc, s.match_size, mul_one],
    ← neg_mul ((↑(5 * n : ℤ)) : ℝ) h, mul_le_mul_iff_left₀ s.pos,
    mul_le_mul_iff_left₀ s.pos]
  norm_cast

theorem slab_iff (v : SlabLabel) : u ∈ Icc (lo n (5 * n) v) (hi n (5 * n) v) ↔
    ‖locate h u‖ ≤ 5 ∧
      (if v.2 then 1 ≤ locate h u v.1 else locate h u v.1 ≤ -1) := by
  rw [mem_slab s.positive, s.bounds]
  apply and_congr_right'
  split
  · rw [locate, ← s.match_size, mul_le_mul_iff_left₀ s.pos]
    norm_cast
  rw [locate, ← s.match_size, ← neg_mul, mul_le_mul_iff_left₀ s.pos]
  norm_cast

theorem sample_bounds (i : Sample n) : 1 ≤ ‖place h i‖ ∧ ‖place h i‖ ≤ 5 := by
  obtain ⟨v, hv⟩ := i.property
  obtain ⟨hl, hu⟩ := (s.slab_iff v).mp hv
  refine ⟨le_trans ?_ (norm_le_pi_norm (place h i) v.1), hl⟩
  rw [Real.norm_eq_abs, abs_eq_max_neg, place]
  split at hu
  · exact le_max_of_le_left hu
  exact le_max_of_le_right (by linarith)

theorem common_slab (ha : a ∈ middle) :
    ∃ v : SlabLabel, ∀ u, dist (locate h u) a < h →
      u ∈ Icc (lo n (5 * n) v) (hi n (5 * n) v) := by
  have he : ¬∀ i, ‖a i‖ ≤ 2 :=
    fun he ↦ ha.1.not_ge ((pi_norm_le_iff_of_nonneg (by norm_num)).mpr he)
  obtain ⟨i, hi⟩ := not_forall.mp he
  rw [Real.norm_eq_abs, abs_le, not_and_or] at hi
  have hh (u) (hu : dist (locate h u) a < h) : ‖locate h u‖ ≤ 5 := by
    rw [dist_eq_norm] at hu
    linarith [norm_le_norm_sub_add (locate h u) a, ha.2, s.small]
  have hd (u) (hu : dist (locate h u) a < h) :
      -h < locate h u i - a i ∧ locate h u i - a i < h := by
    have h' := (dist_pi_lt_iff s.pos).mp hu i
    rwa [Real.dist_eq, abs_lt] at h'
  rcases hi with hi | hi
  · exact ⟨(i, false), fun u hu ↦ (s.slab_iff _).mpr
      ⟨hh _ hu, show locate h u i ≤ -1 by linarith [hd _ hu, s.small]⟩⟩
  exact ⟨(i, true), fun u hu ↦ (s.slab_iff _).mpr
    ⟨hh _ hu, show 1 ≤ locate h u i by linarith [hd _ hu, s.small]⟩⟩

end Scale

end TopologyByExample.FixedPointIndex.Cubical.Rim
