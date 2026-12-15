/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.Real.OfDigits

/-!
# A one-parameter subgroup with many limits of powers

Code a subset of the naturals by the base-five fraction with digits 1 and 3.
Raising the corresponding circle element to the fifth power shifts the code.
The two possible leading digits give disjoint closed arcs. Hence the ultrafilter
limits of successive fifth powers recover the ultrafilter, coordinate by coordinate.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.CompactCover

open Set Filter Topology Cardinal Real
noncomputable section

open scoped Classical in
private def digit (s : Set ℕ) (n : ℕ) : Fin 5 := if n ∈ s then 1 else 3

private def val (s : Set ℕ) (n : ℕ) := ofDigits fun i ↦ digit s (i+n)

private theorem step (s : Set ℕ) (n : ℕ) :
    5 * val s n = (digit s n).val + val s (n+1) := by
  have h := ofDigits_eq_sum_add_ofDigits (fun i ↦ digit s (i+n)) 1
  norm_num [ofDigitsTerm, Nat.add_right_comm _ 1 n, Nat.add_assoc, Nat.add_comm 1 n] at h
  unfold val
  rw [h]
  ring

/-- The real parameters for a circle coordinate indexed by a subset of the naturals. -/
public def angle (s : Set ℕ) : ℝ := 2 * π * val s 0

private theorem shift (s : Set ℕ) (n : ℕ) :
    Circle.exp (angle s) ^ (5^n : ℕ) = Circle.exp (2 * π * val s n) := by
  induction n with
  | zero => simp [angle]
  | succ n ih =>
    rw [pow_succ, pow_mul, ih, ← Circle.exp_natCast_mul]
    push_cast
    rw [mul_left_comm, step, mul_add, Circle.exp_add]
    have h : Circle.exp (2 * π * (digit s n).val) = 1 := by
      exact_mod_cast Circle.exp_two_pi_mul_int ((digit s n).val : ℤ)
    rw [h, one_mul]

private def arc (i : ℝ) := Circle.exp '' Icc (2 * π * i / 5) (2 * π * (i+1) / 5)

private theorem closed_arc (i : ℝ) : IsClosed (arc i) :=
  (isCompact_Icc.image Circle.exp.continuous).isClosed

private theorem separate : Disjoint (arc 1) (arc 3) := by
  apply disjoint_left.mpr
  rintro _ ⟨x, ⟨hx, hx'⟩, rfl⟩ ⟨y, ⟨hy, hy'⟩, he⟩
  have h := Circle.exp_injOn_Icc (a := 2*π/5) (b := 8*π/5) (by linarith [pi_pos])
    (show y ∈ _ from ⟨by linarith [pi_pos], by linarith⟩)
    (show x ∈ _ from ⟨by linarith, by linarith [pi_pos]⟩) he
  linarith [pi_pos]

private theorem code (s : Set ℕ) (n : ℕ) :
    Circle.exp (angle s) ^ (5^n : ℕ) ∈ arc (digit s n).val := by
  rw [shift]
  refine ⟨_, ⟨?_, ?_⟩, rfl⟩
  · have h : 0 ≤ val s (n+1) := ofDigits_nonneg _
    nlinarith [mul_nonneg (show 0 ≤ 2 * π by positivity)
      (show 0 ≤ 5 * val s n - (digit s n).val by linarith [step s n])]
  · have h : val s (n+1) ≤ 1 := ofDigits_le_one _
    nlinarith [mul_nonneg (show 0 ≤ 2 * π by positivity)
      (show 0 ≤ (digit s n).val + 1 - 5 * val s n by linarith [step s n])]

/-- A subset of the torus containing the limits of these powers has size above continuum. -/
public theorem many_limits (Y : Set (Set ℕ → Circle))
    (h : ∀ p : Ultrafilter ℕ, ∃ y ∈ Y, ∀ s : Set ℕ,
      Tendsto (fun n : ℕ ↦ Circle.exp (angle s) ^ (5^n : ℕ)) p (𝓝 (y s))) :
    𝔠 < #Y := by
  choose f hf ht using h
  have hinj : Function.Injective (fun p ↦ (⟨f p, hf p⟩ : Y)) := by
    intro p q e
    have he : f p = f q := congrArg Subtype.val e
    have aux (u v : Ultrafilter ℕ) (huv : f u = f v) (s : Set ℕ) (hs : s ∈ u) : s ∈ v := by
      by_contra hn
      have hl : f u s ∈ arc 1 := by
        apply (closed_arc _).mem_of_tendsto (ht u s)
        filter_upwards [show ∀ᶠ n in (u : Filter ℕ), n ∈ s from hs] with n hns
        simpa [digit, hns] using code s n
      have hr : f v s ∈ arc 3 := by
        apply (closed_arc _).mem_of_tendsto (ht v s)
        filter_upwards [show ∀ᶠ n in (v : Filter ℕ), n ∉ s from
          Ultrafilter.compl_mem_iff_notMem.mpr hn]
          with n hns
        simpa [digit, hns] using code s n
      rw [huv] at hl
      exact disjoint_left.mp separate hl hr
    exact Ultrafilter.ext fun s ↦ ⟨aux p q he s, aux q p he.symm s⟩
  have hle := mk_le_of_injective hinj
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at hle
  exact (cantor 𝔠).trans_le hle

end
end TopologyByExample.OpenProblems.Solutions.CompactCover
