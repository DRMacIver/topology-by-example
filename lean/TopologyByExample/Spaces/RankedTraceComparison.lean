/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceFirst
public import Mathlib.Analysis.Calculus.FDeriv.Basic
import Mathlib.Tactic.Linarith

/-!
# Comparison of first differences

A differentiable map cannot move a sufficiently late first
discrepancy to an earlier sufficiently late position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {a b : Branch}

theorem late {P : ℕ → Prop} (h : ∀ᶠ n in atTop, P n) (a : Branch) :
    ∀ᶠ u in 𝓝 a, ∀ n, First u a n → P n := by
  obtain ⟨k, hk⟩ := eventually_atTop.1 h
  have hlim : Tendsto (fun u ↦ |code u - code a|) (𝓝 a) (𝓝 0) := by
    simpa using (code_continuous.continuousAt (x := a)).tendsto.sub_const (code a)
      |>.abs
  filter_upwards [hlim.eventually (gt_mem_nhds (half_pos (scale_pos k)))] with u hu
  intro n hn
  apply hk
  exact le_of_not_gt fun h ↦
    (not_lt.mpr (le_trans (div_le_div_of_nonneg_right (scale_anti h.le) (by norm_num))
      hn.lower)) hu

theorem order {f : ℝ → ℝ} (hf : DifferentiableAt ℝ f (code a)) (he : f (code a) = code b) :
    ∀ᶠ p : Branch × Branch in 𝓝 (a, b), f (code p.1) = code p.2 →
      ∀ n m, First p.1 a n → First p.2 b m → n ≤ m := by
  obtain ⟨c, hc⟩ := hf.isBigO_sub.bound
  let C := |c| + 1
  have hp : 0 < C := by dsimp [C]; positivity
  have hu : Tendsto (fun p : Branch × Branch ↦ code p.1) (𝓝 (a, b)) (𝓝 (code a)) :=
    (code_continuous.comp continuous_fst).continuousAt
  have hv : Tendsto Prod.snd (𝓝 (a, b)) (𝓝 b) := continuous_snd.continuousAt
  filter_upwards [hu.eventually hc, hv.eventually
    (late (scale_small 1 (inv_pos.mpr hp)) b)] with p h k
  intro h' n m hn hm
  by_contra! hmn
  simp only [Real.norm_eq_abs, he, h'] at h
  have hh := k m hm
  rw [pow_one, inv_mul_eq_div, lt_div_iff₀ hp] at hh
  have hi : |code p.1 - code a| ≤ 2 * scale (m + 1) :=
    (near hn.1).trans (mul_le_mul_of_nonneg_left (scale_anti hmn) (by norm_num))
  have hk : c ≤ C := (le_abs_self c).trans (by dsimp [C]; linarith)
  exact hh.not_ge (hm.lower.trans (h.trans
    ((mul_le_mul hk hi (abs_nonneg _) hp.le).trans_eq (mul_comm _ _))))

end TopologyByExample.RankedTrace
