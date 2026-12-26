/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.Arcs
import Mathlib.Tactic.Linarith

/-!
# Approximation by Lipschitz paths

Uniform continuity and small arcs give uniform approximation by Lipschitz paths. The
mesh estimates also bound the effect of left translation on successive increments.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology unitInterval
open scoped NNReal

namespace TopologyByExample.PathAmenability

variable {K : Type} [MetricSpace K]

noncomputable section

/-- Uniform mesh, with parameters beyond the last step held at the right endpoint. -/
def grid (n i : ℕ) : I := projIcc 0 1 zero_le_one (i / (n : ℝ))

theorem grid_val {n i : ℕ} (hn : 0 < n) (hi : i ≤ n) : (grid n i).val = i / (n : ℝ) := by
  have h : (i : ℝ) / n ∈ I :=
    ⟨by positivity, (div_le_one (Nat.cast_pos.mpr hn)).mpr (Nat.cast_le.mpr hi)⟩
  rw [grid, projIcc_of_mem _ h]

theorem grid_dist {n i : ℕ} (hi : i < n) : dist (grid n i) (grid n (i + 1)) = 1 / (n : ℝ) := by
  have hn := Nat.zero_lt_of_lt hi
  rw [Subtype.dist_eq, grid_val hn hi.le, grid_val hn hi, Real.dist_eq, ← sub_div, Nat.cast_succ,
    show (i : ℝ) - (i + 1) = -1 by linarith, neg_div, abs_neg, abs_of_nonneg (by positivity)]

private theorem subinterval (x : ℝ) (hx : 0 ≤ x) (n : ℕ) (hn : 0 < n) (h : x ≤ n) :
    ∃ i : ℕ, i < n ∧ i ≤ x ∧ x ≤ i + 1 := by
  induction n with
  | zero => exact (Nat.not_lt_zero _ hn).elim
  | succ n ih =>
    rw [Nat.cast_succ] at h
    by_cases hi : n ≤ x
    · exact ⟨n, Nat.lt_succ_self n, hi, h⟩
    have hn : 0 < n := Nat.cast_pos.mp (hx.trans_lt (not_le.mp hi))
    obtain ⟨j, hj, he⟩ := ih hn (not_le.mp hi).le
    exact ⟨j, Nat.lt_succ_of_lt hj, he⟩

theorem mesh {n : ℕ} (hn : 0 < n) (t : I) :
    ∃ i < n, (i : ℝ) ≤ n * t.val ∧ n * t.val ≤ i + 1 ∧ dist t (grid n i) ≤ 1 / (n : ℝ) := by
  have hp : 0 < (n : ℝ) := Nat.cast_pos.mpr hn
  obtain ⟨i, hi, h, h'⟩ := subinterval (n * t.val) (mul_nonneg hp.le t.property.1) n hn
    (mul_le_of_le_one_right hp.le t.property.2)
  refine ⟨i, hi, h, h', ?_⟩
  rw [Subtype.dist_eq, grid_val hn hi.le, Real.dist_eq, abs_le]
  constructor
  · have hi' : i / (n : ℝ) ≤ t.val := (div_le_iff₀ hp).mpr (by linarith)
    linarith [show 0 ≤ (1 : ℝ) / n by positivity]
  · rw [sub_le_iff_le_add, ← add_div]
    exact (le_div_iff₀ hp).mpr (by linarith)

variable [Group K] [IsIsometricSMul K K] [IsIsometricSMul Kᵐᵒᵖ K]

/-- Approximation of an arbitrary continuous path by a Lipschitz path. -/
theorem SmallArcs.approx (ha : SmallArcs K) (g : C(I, K)) {d : ℝ} (hd : 0 < d) :
    ∃ p : C(I, K), (∃ L : ℝ≥0, LipschitzWith L p) ∧ ∀ t, dist (p t) (g t) ≤ d := by
  have hd' : 0 < d / 2 := by positivity
  obtain ⟨r, hr, harc⟩ := ha _ hd'
  obtain ⟨ε, hε, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous g.continuous) _ (lt_min hr hd')
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  let n := m + 1
  have hn : 0 < n := Nat.succ_pos _
  have hsmall : 1 / (n : ℝ) < ε := by simpa [n] using hm
  obtain ⟨p, hp, hf⟩ := harc.interpolate (fun i ↦ g (grid n i)) n (fun i hi ↦
    (hu (show dist (grid n i) (grid n (i + 1)) < ε by rw [grid_dist hi]; exact hsmall)).trans_le
      (min_le_left _ _))
  refine ⟨p, hp, fun t ↦ ?_⟩
  obtain ⟨i, hi, h, h', hs⟩ := mesh hn t
  have he := (hu (hs.trans_lt hsmall)).trans_le (min_le_right _ _)
  refine (dist_triangle_right _ _ (g (grid n i))).trans ?_
  exact (add_le_add (hf _ hi t h h') he.le).trans_eq (add_halves _)

end

end TopologyByExample.PathAmenability
