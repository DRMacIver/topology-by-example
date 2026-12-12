/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0322.FlatBounds

/-!
# Using a small root to shorten a coset representative

Choose the scale δ and the integer m so that mδ is fixed and mδ² is small.
A small root in the centralizer cancels the endpoint up to an error of order
δ². Divide the exponents by the endpoint time n to control all powers through
mn, using the crude length bound for each remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0322

open Function Topology Set Filter

open scoped Pointwise

namespace Flat.Control

variable {G : Type} [Group G] [TopologicalSpace G]
    {L : EscapeLength G} (D : Control L)

/-- Choose parameters with enough time for the escape estimate and small total error. -/
theorem scale :
    ∃ (m : ℕ) (δ : ℝ), 0 < δ ∧ δ ≤ D.r ∧ m * δ = 4 ∧
      m * ((D.K * D.C + 1) * δ * δ) + 2 * δ ≤ D.r := by
  let T := 4 * (D.K * D.C + 1) + 2
  have ht : 1 < T := by unfold T; linarith [mul_pos D.kpos D.cpos]
  have hr := D.rpos
  have ht' : 0 < T := by linarith
  obtain ⟨m, hm⟩ := exists_nat_gt (T * 4 / D.r)
  have hmp : 0 < (m : ℝ) := lt_trans (by positivity) hm
  let δ : ℝ := 4 / m
  have hd : 0 < δ := by unfold δ; positivity
  have he : m * δ = 4 := mul_div_cancel₀ _ hmp.ne'
  have h : T * δ < D.r := by
    rw [div_lt_iff₀ hr] at hm
    unfold δ
    rw [← mul_div_assoc, div_lt_iff₀ hmp, mul_comm D.r]
    exact hm
  refine ⟨m, δ, hd, (le_mul_of_one_le_left hd.le ht.le).trans h.le, he, ?_⟩
  calc
    _ = (m * δ * (D.K * D.C + 1) + 2) * δ := by ring
    _ ≤ D.r := by rw [he]; exact h.le

private theorem segment_bound (v : G) (n m : ℕ) (hn : 0 < n)
    (h : m * L (v ^ n) + n * L v ≤ D.r) : (↑(n * m) : ℝ) * L v ≤ 1 := by
  apply D.escape
  intro j hj
  have he : v ^ j = (v ^ n) ^ (j / n) * v ^ (j % n) := by
    rw [← pow_mul, ← pow_add, Nat.div_add_mod]
  rw [he]
  apply (L.mul _ _).trans
  apply le_trans _ h
  apply add_le_add
  · exact (length_pow L.one L.mul _ _).trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.div_le_of_le_mul hj)) (L.nonneg _))
  · exact (length_pow L.one L.mul _ _).trans
      (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.mod_lt _ hn).le) (L.nonneg _))

private theorem end_error {x a : G} {n : ℕ} {δ : ℝ}
    (hd : δ ≤ D.r) (hx : n * L x ≤ δ) (ha : n * L a ≤ δ)
    (he : L (x ^ n * a ^ n) ≤ δ * δ) :
    L ((x * a) ^ n) ≤ (D.K * D.C + 1) * δ * δ := by
  have hw : 0 ≤ δ := (mul_nonneg (Nat.cast_nonneg n) (L.nonneg x)).trans hx
  have hm := mul_le_mul_of_nonneg_left hx (mul_nonneg (mul_pos D.kpos D.cpos).le hw)
  calc
    _ = L (((x * a) ^ n * (x ^ n * a ^ n)⁻¹) * (x ^ n * a ^ n)) := by rw [inv_mul_cancel_right]
    _ ≤ _ := L.mul _ _
    _ ≤ n * (D.K * (D.C * δ * L x)) + δ * δ :=
      add_le_add (D.product_power x a n hd hx ha) he
    _ ≤ (D.K * D.C + 1) * δ * δ := by linarith

/-- If the endpoint nearly cancels, multiplying by the correction makes the
representative strictly shorter. -/
theorem shorter {m n : ℕ} {δ : ℝ} (hd : δ ≤ D.r) (hm : m * δ = 4)
    (he : m * ((D.K * D.C + 1) * δ * δ) + 2 * δ ≤ D.r)
    {x a : G} (hn : 0 < n) (hl : δ / 2 ≤ n * L x)
    (hx : n * L x ≤ δ) (ha : n * L a ≤ δ) (hc : L (x ^ n * a ^ n) ≤ δ * δ) :
    L (x * a) < L x := by
  have h1 := mul_le_mul_of_nonneg_left (D.end_error hd hx ha hc) (Nat.cast_nonneg m)
  have h2 := mul_le_mul_of_nonneg_left (L.mul x a) (Nat.cast_nonneg n)
  have h3 := D.segment_bound (x * a) n m hn (by linarith)
  by_contra! h
  have ht := mul_le_mul_of_nonneg_left h (Nat.cast_nonneg (α := ℝ) (n * m))
  have hb := mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg m)
  push_cast at h3 ht
  linarith

end Flat.Control

end TopologyByExample.OpenProblems.Solutions.TbeOp0322
