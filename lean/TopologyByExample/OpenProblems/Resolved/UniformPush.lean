/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Topology.UniformSpace.Equiv
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Nat.Pairing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pushing compact sets off infinitely many coordinates

There is a uniform homeomorphism of the countable power of the real line that maps the cube of
all sequences with entries in `[-1, 1]` into the set of sequences whose first coordinate vanishes.
Therefore every compact set of sequences can be moved, by a uniform homeomorphism of the whole
space, into a set on which infinitely many coordinates vanish while infinitely many remain free.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.UniformPush

/-- The space of real sequences. -/
abbrev E := ℕ → ℝ

theorem uc_apply {ι : Type*} (i : ι) : UniformContinuous fun x : ι → ℝ ↦ x i :=
  Pi.uniformContinuous_proj _ i

theorem uc_mul {α : Type*} [UniformSpace α] (c : ℝ) {f : α → ℝ} (hf : UniformContinuous f) :
    UniformContinuous fun x ↦ c * f x := Real.uniformContinuous_const_mul.comp hf

/-- Uniformly dominated series of uniformly continuous functions are uniformly continuous. -/
private theorem uc_tsum {α : Type*} [UniformSpace α] {f : ℕ → α → ℝ} {u : ℕ → ℝ}
    (hf : ∀ n, UniformContinuous (f n)) (hu : Summable u) (hfu : ∀ n x, ‖f n x‖ ≤ u n) :
    UniformContinuous fun x ↦ ∑' n, f n x := by
  refine (tendstoUniformly_tsum hu hfu).uniformContinuous (.of_forall fun s ↦ ?_)
  classical
  induction s using Finset.induction_on with
  | empty => simpa only [Finset.sum_empty] using uniformContinuous_const
  | insert a s ha ih => simpa only [Finset.sum_insert ha] using (hf a).add ih

/-- Truncation of `y / 2 ^ (k + 1)` to an interval of size `3 / 2 ^ (k + 1)`. -/
private noncomputable def beta (k : ℕ) (y : ℝ) : ℝ :=
  max (-(3 * (1 / 2) ^ (k + 1))) (min (3 * (1 / 2) ^ (k + 1)) ((1 / 2) ^ (k + 1) * y))

private theorem lipschitz_clamp (c : ℝ) : LipschitzWith 1 fun t : ℝ ↦ max (-c) (min c t) :=
  (LipschitzWith.id.const_min c).const_max (-c)

private theorem uc_beta (k : ℕ) : UniformContinuous (beta k) :=
  (lipschitz_clamp _).uniformContinuous.comp (uc_mul _ uniformContinuous_id)

private theorem norm_beta_le (k : ℕ) (y : ℝ) : ‖beta k y‖ ≤ 3 * (1 / 2) ^ (k + 1) := by
  have : (0 : ℝ) ≤ 3 * (1 / 2) ^ (k + 1) := by positivity
  rw [Real.norm_eq_abs, abs_le]
  exact ⟨le_max_left _ _, max_le (by linarith) (min_le_left _ _)⟩

private theorem beta_of_abs_le {k : ℕ} {y : ℝ} (h : |(1 / 2) ^ (k + 1) * y| ≤
    3 * (1 / 2) ^ (k + 1)) : beta k y = (1 / 2) ^ (k + 1) * y := by
  rw [abs_le] at h
  rw [beta, min_eq_right h.2, max_eq_right h.1]

private theorem summable_bound : Summable fun k : ℕ ↦ 3 * (1 / 2 : ℝ) ^ (k + 1) :=
  ((summable_nat_add_iff 1).2 summable_geometric_two).mul_left 3

private theorem summable_beta (y : E) : Summable fun k ↦ beta k (y k) :=
  .of_norm_bounded summable_bound fun k ↦ norm_beta_le k _

/-- The successive remainders of the first coordinate. -/
private noncomputable def zee (x : E) : ℕ → ℝ
  | 0 => x 0
  | k + 1 => zee x k - beta k (x (k + 1) + 2 ^ (k + 1) * zee x k)

/-- The new later coordinates. -/
private noncomputable def shift (x : E) (k : ℕ) : ℝ := x (k + 1) + 2 ^ (k + 1) * zee x k

private theorem zee_succ (x : E) (k : ℕ) : zee x (k + 1) = zee x k - beta k (shift x k) := rfl

private theorem uc_zee (k : ℕ) : UniformContinuous fun x ↦ zee x k := by
  induction k with
  | zero => exact uc_apply 0
  | succ k ih => exact ih.sub ((uc_beta k).comp ((uc_apply (k + 1)).add (uc_mul _ ih)))

private theorem uc_shift (k : ℕ) : UniformContinuous fun x ↦ shift x k :=
  (uc_apply (k + 1)).add (uc_mul _ (uc_zee k))

private theorem zee_eq (x : E) (k : ℕ) :
    zee x k = x 0 - ∑ j ∈ Finset.range k, beta j (shift x j) := by
  induction k with
  | zero => simp [zee]
  | succ k ih =>
    rw [zee_succ, ih, Finset.sum_range_succ]
    ring

private noncomputable def tail (y : E) (k : ℕ) : ℝ := ∑' j, beta (j + k) (y (j + k))

private theorem tail_succ (y : E) (k : ℕ) : tail y k = beta k (y k) + tail y (k + 1) := by
  have := ((summable_nat_add_iff k).2 (summable_beta y)).tsum_eq_zero_add
  simp only [zero_add] at this
  rw [tail, this, tail]
  congr 2
  funext j
  rw [show j + 1 + k = j + (k + 1) by ring]

private theorem uc_tail (k : ℕ) : UniformContinuous fun y ↦ tail y k :=
  uc_tsum (fun j ↦ (uc_beta (j + k)).comp (uc_apply (j + k)))
    ((summable_nat_add_iff k).2 summable_bound) fun _ _ ↦ norm_beta_le _ _

private noncomputable def back (p : ℝ × E) : E
  | 0 => p.1 + tail p.2 0
  | k + 1 => p.2 k - 2 ^ (k + 1) * (p.1 + tail p.2 k)

private theorem zee_back (p : ℝ × E) (k : ℕ) : zee (back p) k = p.1 + tail p.2 k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    have h : shift (back p) k = p.2 k := by
      rw [shift, ih, back]
      ring
    rw [zee_succ, h, ih, tail_succ p.2 k]
    ring

private theorem shift_back (p : ℝ × E) : shift (back p) = p.2 := by
  funext k
  rw [shift, zee_back, back]
  ring

/-- The uniform homeomorphism that pushes the cube into a hyperplane. -/
private noncomputable def push : E ≃ᵤ ℝ × E where
  toFun x := (x 0 - tail (shift x) 0, shift x)
  invFun := back
  left_inv x := by
    have h (k : ℕ) : x 0 - tail (shift x) 0 + tail (shift x) k = zee x k := by
      have := (summable_beta (shift x)).sum_add_tsum_nat_add k
      rw [zee_eq]
      simp only [tail, add_zero]
      linarith
    funext k
    cases k with
    | zero => exact h 0
    | succ k =>
      change shift x k - 2 ^ (k + 1) * (x 0 - tail (shift x) 0 + tail (shift x) k) = x (k + 1)
      rw [h]
      exact add_sub_cancel_right _ _
  right_inv p := by
    refine Prod.ext ?_ (shift_back p)
    change back p 0 - tail (shift (back p)) 0 = p.1
    rw [shift_back, back]
    ring
  uniformContinuous_toFun := by
    have h : UniformContinuous shift := uniformContinuous_pi.2 uc_shift
    exact ((uc_apply 0).sub ((uc_tail 0).comp h)).prodMk h
  uniformContinuous_invFun := by
    refine uniformContinuous_pi.2 fun k ↦ ?_
    cases k with
    | zero => exact uniformContinuous_fst.add ((uc_tail 0).comp uniformContinuous_snd)
    | succ k =>
      exact ((uc_apply k).comp uniformContinuous_snd).sub
        (uc_mul _ (uniformContinuous_fst.add ((uc_tail k).comp uniformContinuous_snd)))

private theorem abs_zee_le {x : E} (hx : ∀ i, |x i| ≤ 1) (k : ℕ) : |zee x k| ≤ (1 / 2) ^ k := by
  induction k with
  | zero => simpa only [zee, pow_zero] using hx 0
  | succ k ih =>
    have h1 : (1 / 2 : ℝ) ^ (k + 1) * shift x k = (1 / 2) ^ (k + 1) * x (k + 1) + zee x k := by
      rw [shift, mul_add, ← mul_assoc, ← mul_pow]
      norm_num
    have h2 : |(1 / 2 : ℝ) ^ (k + 1) * x (k + 1)| ≤ (1 / 2) ^ (k + 1) := by
      rw [abs_mul, abs_of_nonneg (by positivity)]
      exact mul_le_of_le_one_right (by positivity) (hx _)
    have h3 : (1 / 2 : ℝ) ^ k = 2 * (1 / 2) ^ (k + 1) := by
      rw [pow_succ]
      ring
    have h4 : |(1 / 2 : ℝ) ^ (k + 1) * shift x k| ≤ 3 * (1 / 2) ^ (k + 1) := by
      rw [h1]
      refine (abs_add_le _ _).trans ?_
      rw [h3] at ih
      linarith
    rw [zee_succ, beta_of_abs_le h4, h1]
    rwa [show zee x k - ((1 / 2) ^ (k + 1) * x (k + 1) + zee x k) =
      -((1 / 2) ^ (k + 1) * x (k + 1)) by ring, abs_neg]

private theorem push_fst {x : E} (hx : ∀ i, |x i| ≤ 1) : (push x).1 = 0 := by
  have h1 : Tendsto (fun k ↦ zee x k) atTop (𝓝 (push x).1) := by
    simp only [zee_eq]
    have : (push x).1 = x 0 - ∑' j, beta j (shift x j) := rfl
    rw [this]
    exact tendsto_const_nhds.sub (summable_beta _).hasSum.tendsto_sum_nat
  have h2 : Tendsto (fun k ↦ zee x k) atTop (𝓝 0) :=
    squeeze_zero_norm (abs_zee_le hx)
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
  exact tendsto_nhds_unique h1 h2

/-- A sequence as a sequence of sequences. -/
private def curryE : E ≃ᵤ (ℕ → E) where
  toFun x m k := x (Nat.pair m k)
  invFun y n := y n.unpair.1 n.unpair.2
  left_inv x := by
    funext n
    simp only [Nat.pair_unpair]
  right_inv y := by
    funext m k
    simp only [Nat.unpair_pair]
  uniformContinuous_toFun := uniformContinuous_pi.2 fun _ ↦ uniformContinuous_pi.2 fun _ ↦
    uc_apply _
  uniformContinuous_invFun := uniformContinuous_pi.2 fun n ↦
    (uc_apply n.unpair.2).comp (Pi.uniformContinuous_proj _ n.unpair.1)

private def splitE : (ℕ → ℝ × E) ≃ᵤ (ℕ → E) × E where
  toFun x := (fun m ↦ (x m).2, fun m ↦ (x m).1)
  invFun p m := (p.2 m, p.1 m)
  left_inv _ := rfl
  right_inv _ := rfl
  uniformContinuous_toFun :=
    (uniformContinuous_pi.2 fun m ↦
      uniformContinuous_snd.comp (Pi.uniformContinuous_proj _ m)).prodMk
    (uniformContinuous_pi.2 fun m ↦
      uniformContinuous_fst.comp (Pi.uniformContinuous_proj _ m))
  uniformContinuous_invFun := uniformContinuous_pi.2 fun m ↦
    ((uc_apply m).comp uniformContinuous_snd).prodMk
      ((Pi.uniformContinuous_proj _ m).comp uniformContinuous_fst)

private noncomputable def scale (c : ℕ → ℝ) (hc : ∀ i, 0 < c i) : E ≃ᵤ E where
  toFun x i := (c i)⁻¹ * x i
  invFun x i := c i * x i
  left_inv x := by
    funext i
    simp only [mul_inv_cancel_left₀ (hc i).ne']
  right_inv x := by
    funext i
    simp only [inv_mul_cancel_left₀ (hc i).ne']
  uniformContinuous_toFun := uniformContinuous_pi.2 fun i ↦ uc_mul _ (uc_apply i)
  uniformContinuous_invFun := uniformContinuous_pi.2 fun i ↦ uc_mul _ (uc_apply i)

/-- A compact set can be moved by a uniform homeomorphism, over any space of parameters, so that
infinitely many coordinates vanish on it while infinitely many are free. -/
theorem exists_push {Q : Type*} [UniformSpace Q] {K : Set (Q × E)} (hK : IsCompact K) :
    ∃ Θ : Q × E ≃ᵤ Q × (E × E), (∀ w, (Θ w).1 = w.1) ∧ ∀ w ∈ K, (Θ w).2.2 = 0 := by
  have h1 (i : ℕ) : ∃ c : ℝ, 0 < c ∧ ∀ w ∈ K, |w.2 i| ≤ c := by
    obtain ⟨c, hc⟩ := hK.exists_bound_of_continuousOn (f := fun w ↦ w.2 i)
      ((continuous_apply i).comp continuous_snd).continuousOn
    exact ⟨max c 1, lt_max_of_lt_right one_pos, fun w hw ↦ (hc w hw).trans (le_max_left _ _)⟩
  choose c hc hcK using h1
  let T : E ≃ᵤ E × E := (scale c hc).trans <| curryE.trans <|
    (UniformEquiv.piCongrRight fun _ : ℕ ↦ push).trans <| splitE.trans <|
      curryE.symm.prodCongr (.refl _)
  refine ⟨(UniformEquiv.refl Q).prodCongr T, fun _ ↦ rfl, fun w hw ↦ funext fun m ↦ ?_⟩
  refine push_fst (x := fun k ↦ (c (Nat.pair m k))⁻¹ * w.2 (Nat.pair m k)) fun k ↦ ?_
  rw [abs_mul, abs_of_nonneg (inv_nonneg.2 (hc _).le), inv_mul_le_iff₀ (hc _), mul_one]
  exact hcK _ w hw

end TopologyByExample.OpenProblems.Resolved.UniformPush

end
