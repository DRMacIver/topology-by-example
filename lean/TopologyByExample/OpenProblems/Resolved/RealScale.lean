/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Topology.UniformSpace.Real
public import Mathlib.Topology.Algebra.Order.Archimedean
import Mathlib.Topology.Algebra.UniformConvergence
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic

/-!
# Uniform automorphisms of the line with fast decay

For every `L` and `l` there is an odd increasing homeomorphism `p` of the real line, uniformly
continuous in both directions, such that `L * p (1 / (m + 1)) ≤ p (1 / m)` for `1 ≤ m ≤ l`: an odd
power on `[-1, 1]` and the identity outside.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RealScale

/-- The identity outside `[-1, 1]` and an odd power inside. -/
private noncomputable def bend (n : ℕ) (x : ℝ) : ℝ := if |x| ≤ 1 then x ^ (2 * n + 1) else x

private theorem bend_of_le (n : ℕ) {x : ℝ} (h : |x| ≤ 1) : bend n x = x ^ (2 * n + 1) :=
  ite_eq_left h

private theorem bend_of_gt (n : ℕ) {x : ℝ} (h : 1 < |x|) : bend n x = x := ite_eq_right h.not_ge

private theorem odd_pow (n : ℕ) : Odd (2 * n + 1) := ⟨n, rfl⟩

private theorem abs_bend_le (n : ℕ) {x : ℝ} : |bend n x| ≤ 1 ↔ |x| ≤ 1 := by
  by_cases h : |x| ≤ 1
  · rw [bend_of_le n h, abs_pow]
    exact iff_of_true (pow_le_one₀ (abs_nonneg x) h) h
  · rw [bend_of_gt n (not_le.1 h)]

private theorem bend_neg (n : ℕ) (x : ℝ) : bend n (-x) = -bend n x := by
  by_cases h : |x| ≤ 1
  · rw [bend_of_le n h, bend_of_le n (by rwa [abs_neg]), (odd_pow n).neg_pow]
  · rw [bend_of_gt n (not_le.1 h), bend_of_gt n (by rw [abs_neg]; exact not_le.1 h)]

private theorem strictMono_bend (n : ℕ) : StrictMono (bend n) := by
  intro x y hxy
  by_cases hx : |x| ≤ 1
  · by_cases hy : |y| ≤ 1
    · rw [bend_of_le n hx, bend_of_le n hy]
      exact (odd_pow n).strictMono_pow hxy
    · have h1 := (abs_le.1 ((abs_bend_le n).2 hx)).2
      rw [bend_of_gt n (not_le.1 hy)]
      refine h1.trans_lt ?_
      rcases lt_abs.1 (not_le.1 hy) with h | h
      · exact h
      · linarith [(abs_le.1 hx).1]
  · rw [bend_of_gt n (not_le.1 hx)]
    by_cases hy : |y| ≤ 1
    · have h1 := (abs_le.1 ((abs_bend_le n).2 hy)).1
      refine lt_of_lt_of_le ?_ h1
      rcases lt_abs.1 (not_le.1 hx) with h | h
      · linarith [(abs_le.1 hy).2]
      · linarith
    · rwa [bend_of_gt n (not_le.1 hy)]

private theorem tendsto_atBot_of_odd (n : ℕ) :
    Tendsto (fun x : ℝ ↦ x ^ (2 * n + 1)) atBot atBot := by
  have h : (fun x : ℝ ↦ x ^ (2 * n + 1)) = fun x ↦ -(-x) ^ (2 * n + 1) := funext fun x ↦ by
    rw [(odd_pow n).neg_pow, neg_neg]
  rw [h]
  exact tendsto_neg_atTop_atBot.comp
    ((tendsto_pow_atTop (by omega : 2 * n + 1 ≠ 0)).comp tendsto_neg_atBot_atTop)

private theorem surjective_bend (n : ℕ) : Function.Surjective (bend n) := fun y ↦ by
  by_cases hy : |y| ≤ 1
  · have h1 : Function.Surjective fun x : ℝ ↦ x ^ (2 * n + 1) :=
      (continuous_pow _).surjective (tendsto_pow_atTop (by omega))
        (tendsto_atBot_of_odd n)
    obtain ⟨x, hx⟩ := h1 y
    have hx : x ^ (2 * n + 1) = y := hx
    refine ⟨x, ?_⟩
    rw [bend_of_le n ?_, hx]
    rw [← hx, abs_pow] at hy
    exact (pow_le_one_iff_of_nonneg (abs_nonneg x) (by omega)).1 hy
  · exact ⟨y, bend_of_gt n (not_le.1 hy)⟩

private theorem uniformContinuous_of_eq {f : ℝ → ℝ} (hf : Continuous f)
    (h : ∀ x, 1 < |x| → f x = x) : UniformContinuous f := by
  have h1 : HasCompactSupport fun x ↦ f x - x :=
    HasCompactSupport.intro (isCompact_Icc (a := (-1 : ℝ)) (b := 1)) fun x hx ↦ by
      rw [h x (not_le.1 fun h' ↦ hx (abs_le.1 h')), sub_self]
  have h2 := (h1.uniformContinuous_of_continuous (hf.sub continuous_id)).add uniformContinuous_id
  simpa using h2

/-- There are odd uniform automorphisms of the line with fast decay near zero. -/
theorem exists_scale (L : ℝ) (l : ℕ) : ∃ p : ℝ ≃ ℝ, UniformContinuous p ∧
    UniformContinuous p.symm ∧ (∀ x ε, |p x| ≤ p ε ↔ |x| ≤ ε) ∧ (∀ ε, 0 < ε → 0 < p ε) ∧
    ∀ m : ℕ, 1 ≤ m → m ≤ l → L * p (1 / (m + 1)) ≤ p (1 / m) := by
  have hl : (0 : ℝ) < l + 1 := by positivity
  have hlt : (l : ℝ) / (l + 1) < 1 := (div_lt_one hl).2 (by linarith)
  have hL : 0 < 1 / (|L| + 1) := by positivity
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hL hlt
  let e : ℝ ≃o ℝ := (strictMono_bend n).orderIsoOfSurjective _ (surjective_bend n)
  have he : ∀ x, e x = bend n x := fun x ↦ rfl
  have hneg : ∀ x, e (-x) = -e x := fun x ↦ bend_neg n x
  have h0 : e 0 = 0 := by
    have h := hneg 0
    rw [neg_zero] at h
    linarith
  refine ⟨e.toEquiv, uniformContinuous_of_eq e.continuous fun x hx ↦ bend_of_gt n hx,
    uniformContinuous_of_eq e.symm.continuous fun x hx ↦ ?_, fun x ε ↦ ?_, fun ε hε ↦ ?_,
    fun m hm hml ↦ ?_⟩
  · change e.symm x = x
    rw [e.symm_apply_eq, he, bend_of_gt n hx]
  · change |e x| ≤ e ε ↔ |x| ≤ ε
    rw [abs_le, abs_le, ← hneg, e.le_iff_le, e.le_iff_le]
  · change 0 < e ε
    rw [← h0]
    exact e.strictMono hε
  · have hm0 : (1 : ℝ) ≤ m := by exact_mod_cast hm
    have hm1 : (0 : ℝ) < m + 1 := by linarith
    change L * bend n (1 / (m + 1)) ≤ bend n (1 / m)
    have h1 : |1 / ((m : ℝ) + 1)| ≤ 1 := by
      rw [abs_of_pos (by positivity)]
      exact (div_le_one hm1).2 (by linarith)
    have h2 : |1 / (m : ℝ)| ≤ 1 := by
      rw [abs_of_pos (by positivity)]
      exact (div_le_one (by linarith)).2 hm0
    rw [bend_of_le n h1, bend_of_le n h2]
    have h3 : (m : ℝ) / (m + 1) ≤ l / (l + 1) := by
      rw [div_le_div_iff₀ hm1 hl]
      have : (m : ℝ) ≤ l := by exact_mod_cast hml
      linarith
    have h4 : ((m : ℝ) / (m + 1)) ^ (2 * n + 1) ≤ 1 / (|L| + 1) :=
      ((pow_le_pow_left₀ (by positivity) h3 _).trans (pow_le_pow_of_le_one (by positivity) hlt.le
        (by omega : n ≤ 2 * n + 1))).trans hn.le
    have h5 : (1 / ((m : ℝ) + 1)) = 1 / m * (m / (m + 1)) := by
      field_simp
    rw [h5, mul_pow, mul_left_comm]
    refine mul_le_of_le_one_right (by positivity) ?_
    have h6 : 0 ≤ ((m : ℝ) / (m + 1)) ^ (2 * n + 1) := by positivity
    calc L * ((m : ℝ) / (m + 1)) ^ (2 * n + 1)
        ≤ (|L| + 1) * ((m : ℝ) / (m + 1)) ^ (2 * n + 1) :=
          mul_le_mul_of_nonneg_right (by linarith [le_abs_self L]) h6
      _ ≤ (|L| + 1) * (1 / (|L| + 1)) := mul_le_mul_of_nonneg_left h4 (by positivity)
      _ = 1 := by field_simp

end TopologyByExample.OpenProblems.Resolved.RealScale

end
