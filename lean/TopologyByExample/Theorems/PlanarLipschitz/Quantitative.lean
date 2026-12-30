/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Growth
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Tactic.Linarith

/-!
# The number of detours of a Lipschitz map

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open scoped NNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {a r α q R t : ℝ} {x : ℂ} {n : ℕ} {L : ℝ≥0}

/-- A Lipschitz bound limits how quickly a trace can grow. -/
theorem Trace.rate (h : Trace K f a r α R n x t) (hr : 0 < r)
    (hf : LipschitzOnWith L f K) (hm : MapsTo f K K)
    (hα : 1 < α) (hq : α * L ≤ q) : t ≤ q ^ n * r := by
  have hα' : 0 < α := by linarith
  have hq' : 0 ≤ q := le_trans (mul_nonneg hα'.le L.coe_nonneg) hq
  induction h with
  | start => rw [pow_zero, one_mul]
  | @next n x y z t u h _ hy hd _ _ hu _ ih =>
    have hd' := (hf.dist_le_mul x (h.mem hm) y hy).trans
      (mul_le_mul_of_nonneg_left hd.le L.coe_nonneg)
    calc
      u = α * dist (f x) (f y) / 2 := hu
      _ ≤ α * L * t := by linarith [mul_le_mul_of_nonneg_left hd' hα'.le]
      _ ≤ q * t := mul_le_mul_of_nonneg_right hq (hr.le.trans h.radius)
      _ ≤ q * (q ^ n * r) := mul_le_mul_of_nonneg_left ih hq'
      _ = q ^ (n + 1) * r := by rw [pow_succ', mul_assoc]

/-- For every growth bound larger than both one and the Lipschitz constant
there are at least logarithmically many successive blocked image pairs. -/
theorem logarithmic_trace (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : LipschitzOnWith L f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x)
    (hq : 1 < q) (hL : (L : ℝ) < q) :
    ∃ a > 0, IsLeast ((fun x ↦ dist x (f x)) '' K) (8 * a) ∧
      ∃ R₀ > 0, ∃ α > 1, α * L < q ∧
      ∀ R ≤ R₀, ∀ r > 0, r ≤ R →
        ∃ n x t, Trace K f a r α R n x t ∧ R < t ∧ t ≤ q ^ n * r ∧
          Real.log (R / r) / Real.log q < n := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf.continuousOn hm hn
  let M := max 1 (L : ℝ)
  have hM : 0 < M := zero_lt_one.trans_le (le_max_left _ _)
  obtain ⟨α, hα, hα'⟩ := exists_between (show 1 < q / M from
    (lt_div_iff₀ hM).mpr (by rw [one_mul]; exact max_lt hq hL))
  have hlt : α * L < q := lt_of_le_of_lt
    (mul_le_mul_of_nonneg_left (le_max_right _ _) (by linarith)) ((lt_div_iff₀ hM).mp hα')
  refine ⟨D.a, D.pos, D.least, D.R, D.radius_pos, α, hα, hlt, ?_⟩
  intro R hR r hr hrR
  obtain ⟨n, x, t, ht, ht'⟩ := D.growth hα hr hR
  have hbound := ht.rate hr hf hm hα hlt.le
  refine ⟨n, x, t, ht, ht', hbound, (div_lt_iff₀ (Real.log_pos hq)).mpr ?_⟩
  rw [← Real.log_pow]
  exact Real.log_lt_log (div_pos (hr.trans_le hrR) hr)
    ((div_lt_iff₀ hr).mpr (ht'.trans_le hbound))

end TopologyByExample.PlanarLipschitz
