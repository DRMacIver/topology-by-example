/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Approximation
import Mathlib.Analysis.Normed.Group.InfiniteSum
import Mathlib.Tactic.Linarith

/-!
# A series of corrections with summable masses

Each call to the one-step approximation lemma halves the remaining
error. The resulting sequence of polynomial values has the required
sum at every integer in the given set.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


variable {E : Set ℤ} {U : Set Circle} {C M : ℝ} {f : E → ℂ}

theorem Step.rescale (h : Step (univ : Set E) U C) (hm : 0 < M)
    (hf : ∀ n, ‖f n‖ ≤ M) :
    ∃ p : Trig, p.Inside U ∧ p.mass ≤ M * C ∧
      ∀ n : E, ‖f n - p.eval n.val‖ ≤ M * (1 / 2) := by
  have he : ‖(M : ℂ)‖ = M := by rw [Complex.norm_real, Real.norm_of_nonneg hm.le]
  have hne : (M : ℂ) ≠ 0 := by exact_mod_cast hm.ne'
  let g (n : E) := f n / (M : ℂ)
  have hg (n : E) (hn : n ∈ (univ : Set E)) : ‖g n‖ ≤ 1 := by
    unfold g
    rw [norm_div, he, div_le_iff₀ hm, one_mul]
    exact hf n
  obtain ⟨p, hp, hpm, hpe⟩ := h.2 g hg
  refine ⟨p.scale M, hp.scale _, ?_, fun n ↦ ?_⟩
  · rw [Trig.mass_scale, he]
    exact mul_le_mul_of_nonneg_left hpm hm.le
  have ha : f n - M * p.eval n.val = M * (g n - p.eval n.val) := by
    unfold g
    rw [mul_sub, mul_div_cancel₀ _ hne]
  rw [Trig.eval_scale, ha, norm_mul, he]
  exact mul_le_mul_of_nonneg_left (hpe n (mem_univ _)) hm.le

theorem Step.series (h : Step (univ : Set E) U C) (hm : 0 < M)
    (hf : ∀ n, ‖f n‖ ≤ M) :
    ∃ p : ℕ → Trig, (∀ k, (p k).Inside U) ∧ Summable (fun k ↦ (p k).mass) ∧
      ∀ n : E, HasSum (fun k ↦ (p k).eval n.val) (f n) := by
  let r (k : ℕ) : ℝ := M * (1 / 2) ^ k
  let D (k : ℕ) := {g : E → ℂ // ∀ n, ‖g n‖ ≤ r k}
  have hr (k) : 0 < r k := by unfold r; positivity
  choose q hq hqm hqe using fun k (g : D k) ↦ h.rescale (hr k) g.property
  let next (k : ℕ) (g : D k) : D (k + 1) :=
    ⟨fun n ↦ g.val n - (q k g).eval n.val, fun n ↦ by
      simpa only [r, pow_succ, mul_assoc] using hqe k g n⟩
  let u : ∀ k, D k := Nat.rec (motive := D) ⟨f, fun n ↦ by simpa [r] using hf n⟩ next
  let p (k : ℕ) := q k (u k)
  have hs : Summable (fun k ↦ (p k).mass) := by
    have ht : Summable (fun k ↦ r k * C) :=
      ((summable_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
        one_half_lt_one).mul_left M).mul_right C
    exact Summable.of_nonneg_of_le (fun k ↦ (p k).mass_nonneg) (fun k ↦ hqm k (u k)) ht
  refine ⟨p, fun k ↦ hq k _, hs, fun n ↦ ?_⟩
  have hn : Summable (fun k ↦ ‖(p k).eval n.val‖) :=
    Summable.of_nonneg_of_le (fun _ ↦ norm_nonneg _) (fun k ↦ (p k).norm_eval_le _) hs
  have he (m : ℕ) : f n - ∑ k ∈ Finset.range m, (p k).eval n.val = (u m).val n := by
    induction m with
    | zero => rw [Finset.sum_range_zero, sub_zero]; rfl
    | succ m ih =>
      rw [Finset.sum_range_succ, ← sub_sub, ih]
  rw [hasSum_iff_tendsto_nat_of_summable_norm hn, tendsto_iff_norm_sub_tendsto_zero]
  have ht : Tendsto r atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num : (0 : ℝ) ≤ 1 / 2) one_half_lt_one).const_mul M
  exact squeeze_zero (fun _ ↦ norm_nonneg _) (fun m ↦ by
    rw [norm_sub_rev, he]
    exact (u m).property _) ht

end
end TopologyByExample.OpenI0
