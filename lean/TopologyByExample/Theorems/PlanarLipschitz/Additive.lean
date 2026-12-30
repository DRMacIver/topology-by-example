/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.FineArea
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# The product of collar area and excess expansion

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped ENNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {δ e A c a : ℝ} {n : ℕ}

/-- If an excess of e suffices on the scale 8δ, count as many
arithmetic steps of size e as fit inside a band of width δ, provided
the sum of omitted lengths remains small. -/
theorem Displacement.additive_area (D : Displacement K f) (hδ : 0 < δ)
    (hR : 4 * δ ≤ D.R) (hn : 64 * n * δ ≤ D.a) (he : 0 < e) (he' : n * e ≤ δ)
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y < 8 * δ → dist (f x) (f y) ≤ dist x y + e) :
    n * (Real.pi * D.a * δ / 8) ≤ volume.real (shell K δ) := by
  let r (i : ℕ) := 2 * δ + i * e
  let t (i : ℕ) := r i + e / 2
  have hstep (i) : r (i + 1) = r i + e := by
    unfold r
    push_cast
    linarith
  have hr : Monotone r := monotone_nat_of_le_succ fun i ↦ by linarith [hstep i]
  have hlast : r n ≤ 4 * δ := by unfold r; linarith
  have ht (i) : r i < t i ∧ t i ≤ r (i + 1) := by
    unfold t
    constructor <;> linarith [hstep i]
  refine D.fine_area hδ hR hn r t hr (by simp [r]) hlast (fun i _ ↦ ht i) ?_
  intro i hi x hx y hy hd
  have hd' : dist x y < 8 * δ := by linarith [(ht i).2, hr hi]
  have hb := h x hx y hy hd'
  unfold t at hd
  linarith [hstep i]

/-- Take one more term than allowed by the area. -/
private theorem many_steps (hδ : 0 < δ) (hc : 0 < c)
    (ha : c * δ ≤ A) (hb : 128 * A ≤ a * c) :
    ∃ n : ℕ, 64 * n * δ ≤ a ∧ n * (c * δ ^ 2 / (2 * A)) ≤ δ ∧
      A < n * (c * δ) := by
  have hp : 0 < c * δ := mul_pos hc hδ
  have hA := hp.trans_le ha
  let n := ⌊A / (c * δ)⌋₊ + 1
  have hn : (n : ℝ) * (c * δ) ≤ 2 * A := by
    have h := (le_div_iff₀ hp).mp (Nat.floor_le (div_nonneg hA.le hp.le))
    unfold n
    push_cast
    linarith
  refine ⟨n, le_of_mul_le_mul_right (by linarith) hc, ?_, ?_⟩
  · rw [← mul_div_assoc, div_le_iff₀ (by linarith)]
    linarith [mul_le_mul_of_nonneg_right hn hδ.le]
  · unfold n
    push_cast
    exact (div_lt_iff₀ hp).mp (Nat.lt_floor_add_one _)

/-- Any sufficiently small upper bound on the area between distances
δ and 3δ, times some positive excess of image distance, exceeds a
constant times the square of the scale. -/
theorem Displacement.product_gap (D : Displacement K f) (hδ : 0 < δ)
    (hR : 4 * δ ≤ D.R) (hc : c = Real.pi * D.a / 8)
    (hs : volume.real (shell K δ) ≤ A) (ha : c * δ ≤ A) (hb : 128 * A ≤ D.a * c) :
    ∃ x ∈ K, ∃ y ∈ K, dist x y < 8 * δ ∧
      c * δ ^ 2 < 2 * A * (dist (f x) (f y) - dist x y) := by
  have hc' : 0 < c := hc.symm ▸ div_pos (mul_pos Real.pi_pos D.pos) (by norm_num)
  have hp : 0 < 2 * A := by linarith [mul_pos hc' hδ]
  obtain ⟨n, hn, he, hgt⟩ := many_steps hδ hc' ha hb
  by_contra! h
  refine hgt.not_ge ?_
  rw [hc, div_mul_eq_mul_div]
  refine le_trans ?_ hs
  refine D.additive_area hδ hR hn (div_pos (mul_pos hc' (sq_pos_of_pos hδ)) hp) he ?_
  intro x hx y hy hd
  rw [← sub_le_iff_le_add', le_div_iff₀ hp, mul_comm]
  exact h x hx y hy hd

end TopologyByExample.PlanarLipschitz
