/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv

/-!
# A contracting recursion for real sequences

For `h ≥ 0` and a real sequence `c` there is exactly one sequence `s` with
`s n = arctan (s (n + 1)) / 2 - h * c n` for all `n`, because `arctan / 2` is a bounded
contraction. We study the map which sends `(h, c)` to `s 0` and the sequence
`a n = c n + s (n + 1)`. It is continuous, `s 0 = 0` if `h = 0`, and `c` depends continuously on
`h`, `s 0` and `a`. If `h > 0`, then all values of `s 0` and `a` occur. So the map is a
homeomorphism, over `h`, from `[0, ∞) × ℝ^ω` onto the set of all `(h, x, a)` in
`[0, ∞) × ℝ × ℝ^ω` such that `x = 0` if `h = 0`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Filter Topology Real

namespace TopologyByExample.OpenProblems.Resolved.ContractingShift

/-- The function `arctan` is a weak contraction. -/
theorem abs_arctan_sub_le (x y : ℝ) : |arctan x - arctan y| ≤ |x - y| := by
  have h := Convex.norm_image_sub_le_of_norm_deriv_le (f := arctan) (C := 1) (s := Set.univ)
    (x := y) (y := x) (fun z _ ↦ differentiableAt_arctan z) (fun z _ ↦ ?_) convex_univ trivial
    trivial
  · simpa using h
  · rw [Real.deriv_arctan, Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact div_le_one_of_le₀ (by nlinarith [sq_nonneg z]) (by positivity)

/-- Values of `arctan` differ by at most `4`. -/
theorem abs_arctan_sub_le_four (x y : ℝ) : |arctan x - arctan y| ≤ 4 := by
  have h1 := arctan_lt_pi_div_two x
  have h2 := arctan_lt_pi_div_two y
  have h3 := neg_pi_div_two_lt_arctan x
  have h4 := neg_pi_div_two_lt_arctan y
  have h5 := pi_le_four
  exact abs_le.2 ⟨by linarith, by linarith⟩

/-- The recursion satisfied by `s`. -/
def IsSolution (h : ℝ) (c s : ℕ → ℝ) : Prop := ∀ n, s n = arctan (s (n + 1)) / 2 - h * c n

/-- There is at most one solution. -/
theorem IsSolution.unique {h : ℝ} {c s s' : ℕ → ℝ} (hs : IsSolution h c s)
    (hs' : IsSolution h c s') : s = s' := by
  have key : ∀ k n, |s n - s' n| ≤ 2 * (1 / 2) ^ k := fun k ↦ by
    induction k with
    | zero =>
      intro n
      rw [hs n, hs' n, sub_sub_sub_cancel_right, ← sub_div, abs_div, abs_two]
      have := abs_arctan_sub_le_four (s (n + 1)) (s' (n + 1))
      rw [pow_zero]
      linarith
    | succ k ih =>
      intro n
      rw [hs n, hs' n, sub_sub_sub_cancel_right, ← sub_div, abs_div, abs_two, pow_succ]
      have := (abs_arctan_sub_le (s (n + 1)) (s' (n + 1))).trans (ih (n + 1))
      linarith
  funext n
  have h1 : Tendsto (fun k : ℕ ↦ 2 * (1 / 2 : ℝ) ^ k) atTop (𝓝 (2 * 0)) :=
    (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).const_mul 2
  rw [mul_zero] at h1
  exact sub_eq_zero.1 (abs_nonpos_iff.1 (ge_of_tendsto' h1 fun k ↦ key k n))

/-- Approximations of the solution. -/
noncomputable def approx : ℕ → ℝ × (ℕ → ℝ) → ℕ → ℝ
  | 0, p, n => - (p.1 * p.2 n)
  | k + 1, p, n => arctan (approx k p (n + 1)) / 2 - p.1 * p.2 n

private theorem continuous_approx (k n : ℕ) : Continuous fun p : ℝ × (ℕ → ℝ) ↦ approx k p n := by
  induction k generalizing n with
  | zero =>
    change Continuous fun p : ℝ × (ℕ → ℝ) ↦ -(p.1 * p.2 n)
    fun_prop
  | succ k ih =>
    exact ((continuous_arctan.comp (ih (n + 1))).div_const 2).sub
      (continuous_fst.mul ((continuous_apply n).comp continuous_snd))

private theorem abs_approx_sub_le (k n : ℕ) (p : ℝ × (ℕ → ℝ)) :
    |approx (k + 1) p n - approx k p n| ≤ 2 * (1 / 2) ^ k := by
  induction k generalizing n with
  | zero =>
    have h := abs_arctan_sub_le_four (approx 0 p (n + 1)) 0
    rw [arctan_zero, sub_zero] at h
    have h1 : approx (0 + 1) p n - approx 0 p n = arctan (approx 0 p (n + 1)) / 2 := by
      simp only [approx]
      ring
    rw [h1, abs_div, abs_two, pow_zero]
    linarith
  | succ k ih =>
    have h1 : approx (k + 1 + 1) p n - approx (k + 1) p n =
        (arctan (approx (k + 1) p (n + 1)) - arctan (approx k p (n + 1))) / 2 := by
      change arctan (approx (k + 1) p (n + 1)) / 2 - p.1 * p.2 n -
        (arctan (approx k p (n + 1)) / 2 - p.1 * p.2 n) = _
      ring
    rw [h1, abs_div, abs_two, pow_succ]
    have := (abs_arctan_sub_le _ _).trans (ih (n + 1))
    linarith

/-- The solution of the recursion. -/
noncomputable def sol (p : ℝ × (ℕ → ℝ)) (n : ℕ) : ℝ :=
  approx 0 p n + ∑' k, (approx (k + 1) p n - approx k p n)

private theorem summable_bound : Summable fun k : ℕ ↦ 2 * (1 / 2 : ℝ) ^ k :=
  (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left 2

/-- The solution depends continuously on the data. -/
theorem continuous_sol (n : ℕ) : Continuous fun p ↦ sol p n :=
  (continuous_approx 0 n).add (continuous_tsum
    (fun k ↦ (continuous_approx (k + 1) n).sub (continuous_approx k n)) summable_bound
    fun k p ↦ abs_approx_sub_le k n p)

private theorem tendsto_approx (p : ℝ × (ℕ → ℝ)) (n : ℕ) :
    Tendsto (fun k ↦ approx k p n) atTop (𝓝 (sol p n)) := by
  have h1 : Summable fun k ↦ approx (k + 1) p n - approx k p n :=
    .of_norm_bounded summable_bound fun k ↦ abs_approx_sub_le k n p
  have h2 := h1.hasSum.tendsto_sum_nat.const_add (approx 0 p n)
  refine h2.congr fun k ↦ ?_
  rw [Finset.sum_range_sub fun k ↦ approx k p n]
  ring

/-- The solution satisfies the recursion. -/
theorem isSolution_sol (p : ℝ × (ℕ → ℝ)) : IsSolution p.1 p.2 (sol p) := fun n ↦ by
  have h1 := (tendsto_approx p n).comp (tendsto_add_atTop_nat 1)
  have h2 := (((continuous_arctan.tendsto _).comp (tendsto_approx p (n + 1))).div_const 2).sub_const
    (p.1 * p.2 n)
  exact tendsto_nhds_unique h1 h2

/-- The solution for `h = 0`. -/
theorem sol_zero (c : ℕ → ℝ) (n : ℕ) : sol (0, c) n = 0 := by
  have h : IsSolution 0 c 0 := fun n ↦ by simp
  exact congrFun ((isSolution_sol (0, c)).unique h) n

/-- The second sequence. -/
noncomputable def out (p : ℝ × (ℕ → ℝ)) (n : ℕ) : ℝ := p.2 n + sol p (n + 1)

/-- The second sequence depends continuously on the data. -/
theorem continuous_out (n : ℕ) : Continuous fun p ↦ out p n :=
  ((continuous_apply n).comp continuous_snd).add (continuous_sol (n + 1))

private theorem sol_eq (p : ℝ × (ℕ → ℝ)) (n : ℕ) :
    arctan (sol p (n + 1)) / 2 + p.1 * sol p (n + 1) = sol p n + p.1 * out p n := by
  rw [isSolution_sol p n, out]
  ring

/-- For positive `h` all values of `s 0` and `a` occur. -/
theorem exists_eq {h : ℝ} (hh : 0 < h) (x : ℝ) (a : ℕ → ℝ) :
    ∃ c, sol (h, c) 0 = x ∧ out (h, c) = a := by
  have h1 : ∀ z, ∃ y, arctan y / 2 + h * y = z := fun z ↦ by
    have hc : Continuous fun y ↦ arctan y / 2 + h * y :=
      (continuous_arctan.div_const 2).add (continuous_const.mul continuous_id)
    refine hc.surjective ?_ ?_ z
    · refine tendsto_atTop_mono (f := fun y ↦ -1 + h * y) (fun y ↦ ?_)
        (tendsto_atTop_add_const_left _ _ (tendsto_id.const_mul_atTop hh))
      have h2 := neg_pi_div_two_lt_arctan y
      have h3 := pi_le_four
      linarith
    · refine tendsto_atBot_mono (f := fun y ↦ 1 + h * y) (fun y ↦ ?_)
        (tendsto_atBot_add_const_left _ _ (tendsto_id.const_mul_atBot hh))
      have h2 := arctan_lt_pi_div_two y
      have h3 := pi_le_four
      linarith
  choose Y hY using h1
  let s : ℕ → ℝ := fun n ↦ Nat.rec x (fun n y ↦ Y (y + h * a n)) n
  have hs : ∀ n, arctan (s (n + 1)) / 2 + h * s (n + 1) = s n + h * a n := fun n ↦ hY _
  let c : ℕ → ℝ := fun n ↦ a n - s (n + 1)
  have h2 : IsSolution h c s := fun n ↦ by
    have := hs n
    simp only [c]
    linarith
  have h3 : sol (h, c) = s := (isSolution_sol (h, c)).unique h2
  refine ⟨c, congrFun h3 0, funext fun n ↦ ?_⟩
  rw [out, h3]
  exact sub_add_cancel _ _

/-- The function `arctan y / 2 + h * y` can be inverted continuously, also in the parameter. -/
private theorem tendsto_of_tendsto {α : Type*} {l : Filter α} {h y : α → ℝ} {h₀ y₀ : ℝ}
    (hh : ∀ i, 0 ≤ h i) (hh₀ : 0 ≤ h₀) (h1 : Tendsto h l (𝓝 h₀))
    (h2 : Tendsto (fun i ↦ arctan (y i) / 2 + h i * y i) l (𝓝 (arctan y₀ / 2 + h₀ * y₀))) :
    Tendsto y l (𝓝 y₀) := by
  have hmono : ∀ {k u v : ℝ}, 0 ≤ k → u ≤ v → arctan u / 2 + k * u ≤ arctan v / 2 + k * v :=
    fun hk huv ↦ add_le_add (div_le_div_of_nonneg_right (arctan_strictMono.monotone huv)
      two_pos.le) (mul_le_mul_of_nonneg_left huv hk)
  have hstrict : ∀ {u v : ℝ}, u < v → arctan u / 2 + h₀ * u < arctan v / 2 + h₀ * v :=
    fun huv ↦ add_lt_add_of_lt_of_le (div_lt_div_of_pos_right (arctan_strictMono huv) two_pos)
      (mul_le_mul_of_nonneg_left huv.le hh₀)
  have h3 : ∀ b, Tendsto (fun i ↦ arctan b / 2 + h i * b) l (𝓝 (arctan b / 2 + h₀ * b)) :=
    fun b ↦ (h1.mul_const b).const_add _
  refine tendsto_order.2 ⟨fun b hb ↦ ?_, fun b hb ↦ ?_⟩
  · filter_upwards [(h3 b).eventually_lt h2 (hstrict hb)] with i hi
    exact not_le.1 fun h4 ↦ hi.not_ge (hmono (hh i) h4)
  · filter_upwards [h2.eventually_lt (h3 b) (hstrict hb)] with i hi
    exact not_le.1 fun h4 ↦ hi.not_ge (hmono (hh i) h4)

/-- The data depend continuously on `h`, `s 0` and `a`. -/
theorem tendsto_snd {α : Type*} {l : Filter α} {p : α → ℝ × (ℕ → ℝ)} {p₀ : ℝ × (ℕ → ℝ)}
    (hp : ∀ i, 0 ≤ (p i).1) (hp₀ : 0 ≤ p₀.1) (h1 : Tendsto (fun i ↦ (p i).1) l (𝓝 p₀.1))
    (h2 : Tendsto (fun i ↦ sol (p i) 0) l (𝓝 (sol p₀ 0)))
    (h3 : ∀ n, Tendsto (fun i ↦ out (p i) n) l (𝓝 (out p₀ n))) (n : ℕ) :
    Tendsto (fun i ↦ (p i).2 n) l (𝓝 (p₀.2 n)) := by
  have h4 : ∀ n, Tendsto (fun i ↦ sol (p i) n) l (𝓝 (sol p₀ n)) := fun n ↦ by
    induction n with
    | zero => exact h2
    | succ n ih =>
      refine tendsto_of_tendsto hp hp₀ h1 ?_
      simp only [sol_eq]
      exact ih.add (h1.mul (h3 n))
  refine ((h3 n).sub (h4 (n + 1))).congr' (.of_forall fun i ↦ ?_) |>.trans_eq ?_
  · exact add_sub_cancel_right _ _
  · exact congrArg 𝓝 (add_sub_cancel_right _ _)

end TopologyByExample.OpenProblems.Resolved.ContractingShift

end
