/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Group.Completion
public import TopologyByExample.OpenProblems.Resolved.GenericNorm
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Data.Finsupp.Encodable

/-!
# A complete group with a universal norm

We complete the free abelian group with respect to the generic norm. Every abelian group with a norm
and a countable set that is dense for the symmetric length has a homomorphism into the completion
that preserves the norm.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.ClassNorm

universe u

/-- A norm in our sense extends to the completion with respect to the symmetric length. -/
theorem IsNorm.exists_completion {A : Type u} [AddCommGroup A] {ν : A → C(ℕ∞, ℝ)}
    (hν : IsNorm ν) :
    ∃ (U : Type u) (_ : NormedAddCommGroup U) (_ : CompleteSpace U) (μ : U → C(ℕ∞, ℝ))
      (i : A →+ U), IsNorm μ ∧ (∀ x, len μ x = ‖x‖) ∧ DenseRange i ∧ ∀ a, μ (i a) = ν a := by
  let S : AddGroupSeminorm A :=
    { toFun := len ν
      map_zero' := hν.len_zero
      add_le' := hν.len_add
      neg' := IsNorm.len_neg }
  let : SeminormedAddCommGroup A := S.toSeminormedAddCommGroup
  have hnorm (a : A) : ‖a‖ = len ν a := rfl
  have hu : UniformContinuous ν := by
    refine (LipschitzWith.of_dist_le_mul (K := 1) fun x y ↦ ?_).uniformContinuous
    rw [dist_eq_norm, dist_eq_norm, NNReal.coe_one, one_mul]
    exact hν.norm_sub_le x y
  let μ : UniformSpace.Completion A → C(ℕ∞, ℝ) := UniformSpace.Completion.extension ν
  have hμ : Continuous μ := UniformSpace.Completion.continuous_extension
  have hμc (a : A) : μ a = ν a := UniformSpace.Completion.extension_coe hu a
  have he (t : ℕ∞) : Continuous fun x ↦ μ x t :=
    (continuous_eval_const (F := C(ℕ∞, ℝ)) t).comp hμ
  have hlen : Continuous (len μ) := (he ⊤).max ((he ⊤).comp continuous_neg)
  refine ⟨UniformSpace.Completion A, inferInstance, inferInstance, μ,
    UniformSpace.Completion.toCompl, ⟨fun x t ↦ ?_, fun x t ↦ ?_, ?_, fun x y t ↦ ?_, fun x k ↦ ?_,
    fun x t ↦ ?_⟩, fun x ↦ ?_, UniformSpace.Completion.denseRange_coe, hμc⟩
  · induction x using UniformSpace.Completion.induction_on with
    | hp => exact isClosed_le continuous_const (he t)
    | ih a => rw [hμc]; exact hν.nonneg a t
  · induction x using UniformSpace.Completion.induction_on with
    | hp => exact isClosed_le (he t) continuous_const
    | ih a => rw [hμc]; exact hν.le_one a t
  · rw [← UniformSpace.Completion.coe_zero, hμc, hν.zero]
  · induction x, y using UniformSpace.Completion.induction_on₂ with
    | hp =>
      exact isClosed_le ((he t).comp continuous_add)
        (((he t).comp continuous_fst).add ((he t).comp continuous_snd))
    | ih a b =>
      rw [← UniformSpace.Completion.coe_add, hμc, hμc, hμc]
      exact hν.add a b t
  · induction x using UniformSpace.Completion.induction_on with
    | hp => exact isClosed_le ((he k).comp continuous_neg) (continuous_const.mul (he k))
    | ih a =>
      rw [← UniformSpace.Completion.coe_neg, hμc, hμc]
      exact hν.neg a k
  · induction x using UniformSpace.Completion.induction_on with
    | hp => exact isClosed_le (he t) (he ⊤)
    | ih a => rw [hμc]; exact hν.le_top a t
  · induction x using UniformSpace.Completion.induction_on with
    | hp => exact isClosed_eq hlen continuous_norm
    | ih a =>
      rw [UniformSpace.Completion.norm_coe, hnorm, len, len, ← UniformSpace.Completion.coe_neg, hμc,
        hμc]

section Extend

variable {A : Type*} [AddCommGroup A] {U G : Type*} [NormedAddCommGroup U] [AddCommGroup G]
  {μ : U → C(ℕ∞, ℝ)} {ν : G → C(ℕ∞, ℝ)}

/-- A homomorphism that preserves the norms extends from a dense subgroup. -/
theorem exists_extend [CompleteSpace U] (hμ : IsNorm μ) (hU : ∀ x, len μ x = ‖x‖) (hν : IsNorm ν)
    (g : A →+ G) (f : A →+ U) (hfg : ∀ a, μ (f a) = ν (g a))
    (hg : ∀ x, ∀ r > 0, ∃ a, len ν (x - g a) < r) : ∃ e : G →+ U, ∀ x, μ (e x) = ν x := by
  have hlen (a : A) : ‖f a‖ = len ν (g a) := by
    rw [← hU, len, len, ← map_neg, hfg, hfg, map_neg]
  let P (x : G) (y : U) : Prop := ∀ r > 0, ∃ a, len ν (x - g a) < r ∧ ‖y - f a‖ < r
  have hP (x : G) : ∃ y, P x y := by
    choose a ha using fun k : ℕ ↦ hg x ((1 / 2) ^ k) (by positivity)
    have hd (j k : ℕ) : ‖f (a j) - f (a k)‖ ≤ (1 / 2) ^ j + (1 / 2) ^ k := by
      rw [← map_sub, hlen, map_sub]
      have h1 := hν.len_add (x - g (a k)) (-(x - g (a j)))
      rw [show x - g (a k) + -(x - g (a j)) = g (a j) - g (a k) by abel, IsNorm.len_neg] at h1
      linarith [ha j, ha k]
    have hc : CauchySeq fun k ↦ f (a k) := by
      refine cauchySeq_of_le_geometric (1 / 2) 2 (by norm_num) fun k ↦ ?_
      rw [dist_eq_norm]
      refine (hd k (k + 1)).trans ?_
      have : (0 : ℝ) < (1 / 2) ^ k := by positivity
      rw [pow_succ]
      linarith
    obtain ⟨y, hy⟩ := cauchySeq_tendsto_of_complete hc
    refine ⟨y, fun r hr ↦ ?_⟩
    have h1 : ∀ᶠ k in atTop, ‖y - f (a k)‖ < r := by
      have := (Metric.tendsto_nhds.1 hy) r hr
      simpa only [dist_eq_norm, norm_sub_rev] using this
    have h2 : ∀ᶠ k : ℕ in atTop, (1 / 2 : ℝ) ^ k < r :=
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)).eventually_lt_const hr
    obtain ⟨k, hk1, hk2⟩ := (h1.and h2).exists
    exact ⟨a k, (ha k).trans hk2, hk1⟩
  have hPμ {x : G} {y : U} (h : P x y) : μ y = ν x := by
    refine eq_of_forall_dist_le fun r hr ↦ ?_
    obtain ⟨a, h1, h2⟩ := h (r / 2) (half_pos hr)
    have h3 := hμ.norm_sub_le y (f a)
    have h4 := hν.norm_sub_le x (g a)
    rw [hU] at h3
    rw [dist_eq_norm]
    have h5 := norm_sub_le_norm_sub_add_norm_sub (μ y) (ν (g a)) (ν x)
    rw [norm_sub_rev (ν (g a)), ← hfg] at h5
    rw [← hfg] at h4
    linarith
  have hPadd {x x' : G} {y y' : U} (h : P x y) (h' : P x' y') : P (x + x') (y + y') := by
    intro r hr
    obtain ⟨a, h1, h2⟩ := h (r / 2) (half_pos hr)
    obtain ⟨a', h1', h2'⟩ := h' (r / 2) (half_pos hr)
    refine ⟨a + a', ?_, ?_⟩
    · rw [map_add, add_sub_add_comm]
      exact (hν.len_add _ _).trans_lt (by linarith)
    · rw [map_add, add_sub_add_comm]
      exact (norm_add_le _ _).trans_lt (by linarith)
  have hPneg {x : G} {y : U} (h : P x y) : P (-x) (-y) := by
    intro r hr
    obtain ⟨a, h1, h2⟩ := h r hr
    refine ⟨-a, ?_, ?_⟩
    · rwa [map_neg, neg_sub_neg, ← neg_sub, IsNorm.len_neg]
    · rwa [map_neg, neg_sub_neg, ← neg_sub, norm_neg]
  have hPuniq {x : G} {y y' : U} (h : P x y) (h' : P x y') : y = y' := by
    have h1 := hPadd h (hPneg h')
    have h2 := hPneg h1
    rw [add_neg_cancel] at h1 h2
    rw [neg_zero] at h2
    rw [← sub_eq_zero, sub_eq_add_neg, ← norm_eq_zero, ← hU, len, hPμ h1, hPμ h2, hν.apply_zero,
      max_self]
  choose e he using hP
  exact ⟨AddMonoidHom.mk' e fun x y ↦ hPuniq (he _) (hPadd (he x) (he y)), fun x ↦ hPμ (he x)⟩

end Extend

/-- The completion with respect to the generic norm is universal. -/
theorem exists_universal : ∃ (U : Type) (_ : NormedAddCommGroup U) (μ : U → C(ℕ∞, ℝ)),
    IsNorm μ ∧ (∀ x, len μ x = ‖x‖) ∧
    (∃ E : Set U, E.Countable ∧ ∀ x, ∀ r > 0, ∃ q ∈ E, len μ (x - q) < r) ∧
    ∀ (G : Type) [AddCommGroup G] (ν : G → C(ℕ∞, ℝ)), IsNorm ν →
      (∃ x : ℕ → G, ∀ y, ∀ r > 0, ∃ k, len ν (y - x k) < r) →
      ∃ e : G →+ U, ∀ x, μ (e x) = ν x := by
  obtain ⟨σ, hσ, hgen⟩ := exists_generic
  obtain ⟨U, _, _, μ, ι, hμ, hU, hι, hμι⟩ := hσ.exists_completion
  have hdist (x y : U) : ‖μ x - μ y‖ ≤ ‖x - y‖ := hU (x - y) ▸ hμ.norm_sub_le x y
  have hμc : Continuous μ := by
    refine (LipschitzWith.of_dist_le_mul (K := 1) fun x y ↦ ?_).continuous
    rw [dist_eq_norm, dist_eq_norm, NNReal.coe_one, one_mul]
    exact hdist x y
  refine ⟨U, _, μ, hμ, hU, ⟨range ι, countable_range ι, fun x r hr ↦ ?_⟩,
    fun G _ ν hν ⟨x, hx⟩ ↦ ?_⟩
  · obtain ⟨a, ha⟩ := hι.exists_dist_lt x hr
    exact ⟨_, mem_range_self a, by rwa [hU, ← dist_eq_norm]⟩
  have hρ : IsNorm (ν ∘ lin x) := hν.comp _
  have hstart : Near 0 ((1 / 2) ^ 0) σ 0 (ν ∘ lin x) := fun b hb ↦ by
    have : b = 0 := Finsupp.ext fun i ↦ hb i (Nat.zero_le i)
    subst this
    simp [hσ.zero, hν.zero, size_zero]
  choose! w hw1 hw2 using fun (n : ℕ) (u : ℕ → F) (h : Near n ((1 / 2) ^ n) σ u (ν ∘ lin x)) ↦
    hgen _ hρ n n u h ((1 / 2) ^ (n + 1)) (by positivity)
  let u : ℕ → ℕ → F := fun n ↦ Nat.rec 0 w n
  have hu (n : ℕ) : Near n ((1 / 2) ^ n) σ (u n) (ν ∘ lin x) := by
    induction n with
    | zero => exact hstart
    | succ n ih => exact hw1 n (u n) ih
  have hu2 (n i : ℕ) (hi : i < n) : ‖ι (u (n + 1) i) - ι (u n i)‖ < 3 * (1 / 2) ^ n := by
    rw [← map_sub, ← hU, len, ← map_neg, hμι, hμι]
    exact hw2 n (u n) (hu n) i hi
  have hlim (i : ℕ) : ∃ v, Tendsto (fun n ↦ ι (u n i)) atTop (𝓝 v) := by
    have hc : CauchySeq fun k ↦ ι (u (k + (i + 1)) i) := by
      refine cauchySeq_of_le_geometric (1 / 2) 3 (by norm_num) fun k ↦ ?_
      rw [dist_eq_norm, norm_sub_rev, show k + 1 + (i + 1) = k + (i + 1) + 1 by ring]
      refine (hu2 _ i (by omega)).le.trans ?_
      have : (1 / 2 : ℝ) ^ (k + (i + 1)) ≤ (1 / 2) ^ k :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_add_right _ _)
      linarith
    obtain ⟨v, hv⟩ := cauchySeq_tendsto_of_complete hc
    exact ⟨v, (tendsto_add_atTop_iff_nat (f := fun n ↦ ι (u n i)) (i + 1)).1 hv⟩
  choose v hv using hlim
  have hlin (b : F) : μ (lin v b) = ν (lin x b) := by
    have h1 : Tendsto (fun n ↦ σ (lin (u n) b)) atTop (𝓝 (μ (lin v b))) := by
      have h2 : Tendsto (fun n ↦ lin (ι ∘ u n) b) atTop (𝓝 (lin v b)) :=
        tendsto_finsetSum _ fun i _ ↦ (hv i).const_smul (b i)
      refine ((hμc.tendsto _).comp h2).congr fun n ↦ ?_
      rw [Function.comp_apply, ← map_lin, hμι]
    refine tendsto_nhds_unique h1 (tendsto_iff_norm_sub_tendsto_zero.2 ?_)
    obtain ⟨m, hm⟩ := exists_below {b}
    have h3 : Tendsto (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n * size b) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
        (by norm_num)).mul_const (size b : ℝ)
    refine squeeze_zero' (.of_forall fun _ ↦ norm_nonneg _) ?_ h3
    filter_upwards [eventually_ge_atTop m] with n hn
    exact hu n b ((hm b (Finset.mem_singleton_self b)).mono hn)
  refine exists_extend hμ hU hν (lin x) (lin v) hlin fun y r hr ↦ ?_
  obtain ⟨k, hk⟩ := hx y r hr
  exact ⟨gen k, by rwa [lin_gen]⟩

end TopologyByExample.OpenProblems.Resolved.ClassNorm
