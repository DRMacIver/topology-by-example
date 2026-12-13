/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Block
public import TopologyByExample.OpenProblems.Solutions.TbeOp0928.Interval

/-!
# The radial coordinate and the triangle of directions

Subtract the smallest of the three deficits before normalizing. Wherever the radius
is positive the resulting vector has nonnegative entries summing to one, and at least
one vanishes. On a scaled edge vector we recover both the radius and the direction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0928

open scoped Fin.CommRing

/-- The sum of the three deficits. -/
def total (a : A) := ∑ i, loss a i

/-- The smallest deficit. -/
def least (a : A) := min (loss a 0) (min (loss a 1) (loss a 2))

/-- The sum after translating the smallest deficit to zero. -/
def spread (a : A) := total a - 3 * least a

private theorem least_le_loss (a : A) (i : L) : least a ≤ loss a i := by
  unfold least
  fin_cases i
  · exact min_le_left _ _
  · exact (min_le_right _ _).trans (min_le_left _ _)
  · exact (min_le_right _ _).trans (min_le_right _ _)

private theorem least_nn (a : A) : 0 ≤ least a :=
  le_min (los_nn a _) (le_min (los_nn a _) (los_nn a _))

private theorem least_zero {a : A} {i : L} (he : loss a i = 0) : least a = 0 :=
  le_antisymm ((least_le_loss a i).trans he.le) (least_nn a)

private theorem total_at (a : A) (i : L) :
    total a = loss a i + loss a (i + 1) + loss a (i + 2) := by
  unfold total
  rw [Fin.sum_univ_three]
  fin_cases i <;> norm_num <;> ring

/-- Radius of a subcontinuum in the cone model. -/
def rad (a : A) : unitInterval :=
  ⟨max 0 (min (4 * spread a) (2 - 4 * total a)), le_max_left _ _, by
    apply max_le zero_le_one
    rcases le_total (4 * total a) 1 with h | h
    · exact (min_le_left _ _).trans (by unfold spread; linarith [least_nn a])
    · exact (min_le_right _ _).trans (by linarith)⟩

/-- The region where the radial coordinate is nonzero. -/
abbrev P := {a : A // rad a ≠ 0}

/-- The normalized deficit vector on the boundary of the triangle. -/
def vec (a : P) : V := fun i ↦ (loss a.val i - least a.val) / spread a.val

private theorem spread_bounds (a : P) : 0 < spread a.val ∧ total a.val < 1 / 2 := by
  have h : 0 < (rad a.val).val :=
    lt_of_le_of_ne (rad a.val).property.1 (fun he ↦ a.property (Subtype.ext he.symm))
  change 0 < max 0 (min (4 * spread a.val) (2 - 4 * total a.val)) at h
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp ((lt_max_iff.mp h).resolve_left (lt_irrefl _))
  constructor <;> linarith

theorem loss_small (a : P) (i : L) : loss a.val i < 1 / 2 :=
  lt_of_le_of_lt (Finset.single_le_sum (f := loss a.val)
    (fun k _ ↦ los_nn a.val k) (Finset.mem_univ i)) (spread_bounds a).2

theorem loss_pos (a : P) : ∃ i, 0 < loss a.val i := by
  by_contra! h
  have he := (spread_bounds a).1
  unfold spread at he
  rw [total_at a.val 0] at he
  linarith [h 0, h (0 + 1), h (0 + 2), least_nn a.val]

private theorem least_cont : Continuous least := by
  have hc (i : L) : Continuous fun a ↦ loss a i := (continuous_apply i).comp loss_c
  exact (hc _).min ((hc _).min (hc _))

private theorem total_cont : Continuous total :=
  continuous_finsetSum _ fun i _ ↦ (continuous_apply i).comp loss_c

private theorem spread_cont : Continuous spread :=
  total_cont.sub (continuous_const.mul least_cont)

theorem rad_c : Continuous rad :=
  (continuous_const.max ((continuous_const.mul spread_cont).min
    (continuous_const.sub (continuous_const.mul total_cont)))).subtype_mk _

theorem vec_c : Continuous vec := by
  refine continuous_pi fun i ↦ ?_
  exact (((continuous_apply i).comp (loss_c.comp continuous_subtypeVal)).sub
    (least_cont.comp continuous_subtypeVal)).div (spread_cont.comp continuous_subtypeVal)
      (fun a ↦ (spread_bounds a).1.ne')

private theorem tri_cases : ∀ i j : L, j = i ∨ j = i + 1 ∨ j = i + 2 := by decide

private theorem weight_eqs (i : L) (u : unitInterval) : weights i u i = 1 - u.val ∧
    weights i u (i + 1) = u.val ∧ weights i u (i + 2) = 0 := by
  simp [weights, arm]

private theorem vec_edge (a : P) (i : L) (he : loss a.val (i + 2) = least a.val) :
    ∃ u : unitInterval, vec a = weights i u := by
  have hp := (spread_bounds a).1
  have hn (j : L) : 0 ≤ vec a j :=
    div_nonneg (sub_nonneg.mpr (least_le_loss _ _)) hp.le
  have hs : vec a i + vec a (i + 1) = 1 := by
    unfold vec
    rw [← add_div, div_eq_iff hp.ne', one_mul]
    unfold spread
    rw [total_at a.val i, he]
    ring
  let u : unitInterval := ⟨vec a (i + 1), hn _, by linarith [hn i]⟩
  refine ⟨u, ?_⟩
  funext j
  obtain ⟨e₀, e₁, e₂⟩ := weight_eqs i u
  rcases tri_cases i j with rfl | rfl | rfl
  · rw [e₀]
    exact eq_sub_of_add_eq hs
  · exact e₁.symm
  · simp only [e₂, vec, he, sub_self, zero_div]

theorem vec_at (a : P) (i : L) (he : loss a.val (i + 2) = 0) :
    ∃ u : unitInterval, vec a = weights i u :=
  vec_edge a i (he.trans (least_zero he).symm)

theorem vec_exists (a : P) : ∃ (i : L) (u : unitInterval), vec a = weights i u := by
  have hm : ∃ k, loss a.val k = least a.val := by
    unfold least
    rcases le_total (loss a.val 0) (min (loss a.val 1) (loss a.val 2)) with h | h
    · exact ⟨0, (min_eq_left h).symm⟩
    rw [min_eq_right h]
    rcases le_total (loss a.val 1) (loss a.val 2) with h | h
    · exact ⟨1, (min_eq_left h).symm⟩
    · exact ⟨2, (min_eq_right h).symm⟩
  obtain ⟨k, hk⟩ := hm
  obtain ⟨i, rfl⟩ := (show ∀ k : L, ∃ i : L, k = i + 2 by decide) k
  exact ⟨i, vec_edge a i hk⟩

theorem rad_weights {a : A} {i : L} {u h : unitInterval}
    (he : loss a = ((h : ℝ) / 4) • weights i u) :
    rad a = h ∧ ∀ he' : rad a ≠ 0, vec ⟨a, he'⟩ = weights i u := by
  obtain ⟨e₀, e₁, e₂⟩ := weight_eqs i u
  have hl : least a = 0 := least_zero (i := i + 2) (by simp [he, e₂])
  have ht : total a = h.val / 4 := by
    rw [total_at a i, he]
    simp only [Pi.smul_apply, smul_eq_mul, e₀, e₁, e₂]
    ring
  have hs : spread a = h.val / 4 := by rw [spread, hl, ht]; ring
  constructor
  · apply Subtype.ext
    change max 0 (min (4 * spread a) (2 - 4 * total a)) = h.val
    rw [hs, ht, min_eq_left (by linarith [h.property.2]),
      max_eq_right (by linarith [h.property.1])]
    ring
  · intro ha
    have hp : 0 < spread a := (spread_bounds ⟨a, ha⟩).1
    funext j
    change (loss a j - least a) / spread a = weights i u j
    rw [div_eq_iff hp.ne', hl, sub_zero, he, hs, Pi.smul_apply, smul_eq_mul, mul_comm]

end TopologyByExample.OpenProblems.Solutions.TbeOp0928
