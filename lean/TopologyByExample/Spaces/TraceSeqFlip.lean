/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqCentres
public import TopologyByExample.Spaces.TraceSeqControl
public import Mathlib.Analysis.Calculus.FDeriv.Analytic

/-!
# Superpolynomial estimates at a common flip

In the scale at the first disagreement, the common flipped bit makes the next term decisive.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {l : Filter ℕ} {u v : ℕ → Branch} {a : Branch} {j : ℕ → ℕ}

theorem tends_code (hj : Tendsto j l atTop) (hu : ∀ᶠ n in l, First (u n) a (j n)) :
    Tendsto (fun n ↦ code (u n)) l (𝓝 (code a)) := by
  rw [tendsto_iff_dist_tendsto_zero]
  have ht : Tendsto (fun n ↦ 2 * scale (j n)) l (𝓝 0) := by
    simpa using (scale_summable.tendsto_atTop_zero.comp hj).const_mul 2
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds ht
    (Eventually.of_forall fun _ ↦ dist_nonneg)
    (hu.mono fun _ h ↦ by rw [Real.dist_eq]; exact near h.1)

theorem flip_small (h : Motion) (k : ℕ) (hj : Tendsto j l atTop)
    (hu : ∀ᶠ n in l, First (u n) a (j n)) (hv : ∀ᶠ n in l, First (v n) a (j n)) :
    ∀ᶠ n in l, |h.val (code (v n)) - h.val (code (u n))| ≤ |code (u n) - code a| ^ k := by
  obtain ⟨K, S, hs, hk⟩ :=
    (h.property.1 (code a) (mem_univ _)).hasStrictFDerivAt.exists_lipschitzOnWith
  have hp : 0 < (K : ℝ) + 1 := by positivity
  filter_upwards [hu, hv, (tends_code hj hu).eventually_mem hs,
    (tends_code hj hv).eventually_mem hs, hj.eventually (scale_small k (inv_pos.mpr hp))]
      with n hu' hv' hx hy hm
  have h₁ := hk.dist_le_mul _ hy _ hx
  rw [Real.dist_eq, Real.dist_eq] at h₁
  rw [inv_mul_eq_div, lt_div_iff₀ hp, mul_comm] at hm
  have h₂ := mul_le_mul (le_add_of_nonneg_right zero_le_one) (same_flip hv' hu')
    (abs_nonneg _) hp.le
  exact h₁.trans <| h₂.trans <| hm.le.trans <|
    pow_le_pow_left₀ (half_pos (scale_pos _)).le hu'.lower k

end TopologyByExample.RankedTrace
