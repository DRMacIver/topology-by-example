/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubePush
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A recursion with a carry

Let `F` be a homeomorphism of a square whose first component is a contraction in the second
variable. Starting with a point `z` of the interval and a point `x` of the Hilbert cube we apply the
inverse of `F` to `(z, x 0)`, keep the first component `y 0`, apply the inverse of `F` to the second
component and `x 1`, and so on. The map from `(z, x)` to `y` is a homeomorphism.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CubeMatch

/-- The successive carries of the recursion. -/
@[expose] noncomputable def carry (F : Seg × Seg ≃ₜ Seg × Seg) (p : Seg × Cube) : ℕ → Seg
  | 0 => p.1
  | k + 1 => (F.symm (carry F p k, p.2 k)).2

private noncomputable def run (F : Seg × Seg ≃ₜ Seg × Seg) (p : Seg × Cube) (k : ℕ) : Seg :=
  (F.symm (carry F p k, p.2 k)).1

variable {F : Seg × Seg ≃ₜ Seg × Seg}

private theorem continuous_carry (k : ℕ) : Continuous fun p ↦ carry F p k := by
  induction k with
  | zero => exact continuous_fst
  | succ k ih =>
    exact continuous_snd.comp (F.symm.continuous.comp
      (ih.prodMk ((continuous_apply k).comp continuous_snd)))

private theorem continuous_run : Continuous (run F) := continuous_pi fun k ↦
  continuous_fst.comp (F.symm.continuous.comp
    ((continuous_carry k).prodMk ((continuous_apply k).comp continuous_snd)))

private theorem apply_run (p : Seg × Cube) (k : ℕ) :
    F (run F p k, carry F p (k + 1)) = (carry F p k, p.2 k) := F.apply_symm_apply _

private theorem carry_succ (p : Seg × Cube) (k : ℕ) :
    carry F p (k + 1) = carry F (carry F p 1, fun n ↦ p.2 (n + 1)) k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change (F.symm (carry F p (k + 1), p.2 (k + 1))).2 = (F.symm (carry F _ k, _)).2
    rw [ih]

private theorem run_injective
    (hF : ∀ y c c', |((F (y, c)).1 : ℝ) - (F (y, c')).1| ≤ 1 / 2 * |(c : ℝ) - c'|) :
    Function.Injective (run F) := by
  intro p p' h
  have h1 (n k : ℕ) : |(carry F p k : ℝ) - carry F p' k| ≤ 2 * (1 / 2) ^ n := by
    induction n generalizing k with
    | zero =>
      have h2 := (carry F p k).property
      have h3 := (carry F p' k).property
      rw [pow_zero, abs_le]
      exact ⟨by linarith [h2.1, h3.2], by linarith [h2.2, h3.1]⟩
    | succ n ih =>
      have h2 := hF (run F p k) (carry F p (k + 1)) (carry F p' (k + 1))
      rw [apply_run, congrFun h k, apply_run] at h2
      refine h2.trans ?_
      rw [pow_succ]
      linarith [ih (k + 1)]
  have h2 (k : ℕ) : carry F p k = carry F p' k := by
    have h3 : Tendsto (fun n : ℕ ↦ 2 * (1 / 2 : ℝ) ^ n) atTop (𝓝 (2 * 0)) :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).const_mul 2
    rw [mul_zero] at h3
    exact Subtype.ext (sub_eq_zero.1 (abs_nonpos_iff.1 (ge_of_tendsto' h3 fun n ↦ h1 n k)))
  refine Prod.ext (h2 0) (funext fun k ↦ ?_)
  have h3 := (apply_run p k).symm.trans
    ((congrArg F (Prod.ext (congrFun h k) (h2 (k + 1)))).trans (apply_run p' k))
  exact congrArg Prod.snd h3

private theorem exists_run (n : ℕ) (y : Cube) : ∃ p, ∀ k < n, run F p k = y k := by
  induction n generalizing y with
  | zero => exact ⟨(mid, fun _ ↦ mid), fun k hk ↦ absurd hk (Nat.not_lt_zero k)⟩
  | succ n ih =>
    obtain ⟨p, hp⟩ := ih fun k ↦ y (k + 1)
    let p' : Seg × Cube := ((F (y 0, p.1)).1, fun k ↦ Nat.casesOn k (F (y 0, p.1)).2 p.2)
    have h0 : F.symm (carry F p' 0, p'.2 0) = (y 0, p.1) := F.symm_apply_apply _
    have h1 : carry F p' 1 = p.1 := congrArg Prod.snd h0
    refine ⟨p', fun k hk ↦ ?_⟩
    cases k with
    | zero => exact congrArg Prod.fst h0
    | succ k =>
      rw [← hp k (by omega), run, carry_succ, h1]
      rfl

private theorem run_surjective : Function.Surjective (run F) := by
  intro y
  have h1 : IsClosed (range (run F)) := (isCompact_range continuous_run).isClosed
  choose p hp using fun n ↦ exists_run (F := F) n y
  refine h1.mem_of_tendsto (b := atTop) (f := fun n ↦ run F (p n)) (tendsto_pi_nhds.2 fun k ↦ ?_)
    (.of_forall fun n ↦ mem_range_self _)
  exact tendsto_atTop_of_eventually_const (i₀ := k + 1) fun n hn ↦ hp n k hn

/-- The recursion with a carry is a homeomorphism. -/
theorem exists_recursion
    (hF : ∀ y c c', |((F (y, c)).1 : ℝ) - (F (y, c')).1| ≤ 1 / 2 * |(c : ℝ) - c'|) :
    ∃ V : Seg × Cube ≃ₜ Cube, ∀ p k, F.symm (carry F p k, p.2 k) = (V p k, carry F p (k + 1)) :=
  ⟨Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective (run F) ⟨run_injective hF, run_surjective⟩) continuous_run,
    fun _ _ ↦ rfl⟩

theorem carry_zero (p : Seg × Cube) : carry F p 0 = p.1 := rfl

end TopologyByExample.OpenProblems.Resolved.CubeMatch

end
