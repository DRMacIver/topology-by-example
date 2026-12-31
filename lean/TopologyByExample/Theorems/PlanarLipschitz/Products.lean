/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Shadow
public import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Products of local Lipschitz constants along the limiting orbit

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open scoped NNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {a : ℝ}

namespace Samples

variable (A : Samples K f a)

/-- A local Lipschitz estimate bounds the change of radius at each
sample reaching the neighbourhood. -/
private theorem step_bound (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (i : ℕ) {L : ℝ≥0} (h : ∃ U ∈ 𝓝[K] (f^[i] A.x), LipschitzOnWith L f U) :
    ∀ᶠ j in atTop, A.T j (i + 1) ≤ A.α j * L * A.T j i := by
  obtain ⟨U, hu, hL⟩ := h
  obtain ⟨hx, hy⟩ := A.converge hf hm i
  filter_upwards [A.steps i, hx.eventually (eventually_mem_set.mpr hu),
    hy.eventually (eventually_mem_set.mpr hu)] with j hj hx' hy'
  have hd := (hL.dist_le_mul _ hx' _ hy').trans
    (mul_le_mul_of_nonneg_left hj.close.le L.coe_nonneg)
  rw [hj.radius]
  linarith [mul_le_mul_of_nonneg_left hd (zero_le_one.trans (A.factor j).le)]

/-- Compose the bounds for any fixed number of steps, each on its own
neighbourhood. -/
private theorem product_bound (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (n : ℕ) (L : ℕ → ℝ≥0)
    (h : ∀ i < n, ∃ U ∈ 𝓝[K] (f^[i] A.x), LipschitzOnWith (L i) f U) :
    ∀ᶠ j in atTop,
      A.T j n ≤ A.α j ^ n * (∏ i ∈ Finset.range n, (L i : ℝ)) * A.T j 0 := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hs := A.step_bound hf hm n (h n (Nat.lt_succ_self n))
    have hi := ih fun i hi ↦ h i (Nat.lt_succ_of_lt hi)
    filter_upwards [hs, hi] with j hj hj'
    refine hj.trans ((mul_le_mul_of_nonneg_left hj' (mul_nonneg
      (zero_le_one.trans (A.factor j).le) (L n).coe_nonneg)).trans_eq ?_)
    rw [Finset.prod_range_succ, pow_succ]
    ring

/-- Every prefix of the limiting orbit has product at least one, for
every choice of valid local Lipschitz constants along that prefix. -/
theorem product (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (n : ℕ) (L : ℕ → ℝ≥0)
    (h : ∀ i < n, ∃ U ∈ 𝓝[K] (f^[i] A.x), LipschitzOnWith (L i) f U) :
    1 ≤ ∏ i ∈ Finset.range n, (L i : ℝ) := by
  let P := ∏ i ∈ Finset.range n, (L i : ℝ)
  have ht : Tendsto (fun j ↦ A.α j ^ n * P) atTop (𝓝 P) := by
    simpa only [one_pow, one_mul] using (A.inflation.pow n).mul_const P
  refine ge_of_tendsto ht ?_
  filter_upwards [A.steps n, A.product_bound hf hm n L h] with j hj hj'
  refine (mul_le_mul_iff_left₀ hj.pos).mp ?_
  rw [one_mul]
  exact hj.lower.trans hj'

end Samples

end TopologyByExample.PlanarLipschitz
