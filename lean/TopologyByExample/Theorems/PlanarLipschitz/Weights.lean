/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Dynamics.FixedPoints.Basic
import Mathlib.Tactic.Linarith

/-!
# Choosing weights from bounds on forward products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {L : ℂ → ℝ}

/-- Forward products of multiplicative bounds, including the empty
product at the initial point. -/
def amplification (f : ℂ → ℂ) (L : ℂ → ℝ) (x : ℂ) (n : ℕ) : ℝ :=
  ∏ i ∈ Finset.range n, L (f^[i] x)

/-- If each forward orbit has bounded products, there are arbitrarily
small positive weights that absorb the local multiplicative factors.
Neither the bounds nor the weights need be uniform in the initial point. -/
theorem orbit_weights (hm : MapsTo f K K) (hl : ∀ x ∈ K, 0 ≤ L x)
    (hb : ∀ x ∈ K, ∃ M, ∀ n, amplification f L x n ≤ M) {c : ℝ} (hc : 0 < c) :
    ∃ r : ℂ → ℝ, ∀ x ∈ K, 0 < r x ∧ r x ≤ c ∧ L x * r x ≤ r (f x) := by
  let G (x : ℂ) := sSup (range (amplification f L x))
  have h₁ (x : ℂ) (hx : x ∈ K) (n : ℕ) : amplification f L x n ≤ G x := by
    obtain ⟨M, hM⟩ := hb x hx
    have hd : BddAbove (range (amplification f L x)) :=
      ⟨M, forall_mem_range.mpr hM⟩
    exact le_csSup hd (mem_range_self n)
  have h₂ (x : ℂ) (hx : x ∈ K) : 1 ≤ G x := by
    simpa only [amplification, Finset.range_zero, Finset.prod_empty] using h₁ x hx 0
  have h₃ (x : ℂ) (hx : x ∈ K) : 0 < G x := zero_lt_one.trans_le (h₂ x hx)
  have h₄ (x : ℂ) (hx : x ∈ K) : L x * G (f x) ≤ G x := by
    rcases (hl _ hx).eq_or_lt with he | he
    · rw [← he, zero_mul]
      exact (h₃ _ hx).le
    rw [mul_comm, ← le_div_iff₀ he]
    refine csSup_le (range_nonempty _) ?_
    rintro _ ⟨n, rfl⟩
    rw [le_div_iff₀ he]
    refine le_trans (le_of_eq ?_) (h₁ x hx (n + 1))
    simp only [amplification, Finset.prod_range_succ', iterate_succ_apply, iterate_zero_apply]
  refine ⟨fun x ↦ c / G x, fun x hx ↦ ⟨div_pos hc (h₃ _ hx),
    div_le_self hc.le (h₂ _ hx), ?_⟩⟩
  rw [← mul_div_assoc, div_le_div_iff₀ (h₃ x hx) (h₃ _ (hm hx))]
  linarith [mul_le_mul_of_nonneg_left (h₄ _ hx) hc.le]

end TopologyByExample.PlanarLipschitz
