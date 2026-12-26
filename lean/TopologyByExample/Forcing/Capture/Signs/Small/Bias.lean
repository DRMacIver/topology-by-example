/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Coins
public import TopologyByExample.Forcing.Capture.Signs.Small.Cover
import Mathlib.Analysis.InnerProductSpace.Orthonormal
import Mathlib.MeasureTheory.Function.L2Space

/-!
# Counting coins biased by an event

In a sequence of pairwise independent fair coins the signs are orthonormal. If an event of
probability greater than `1 / k` biases a coin so that one outcome has conditional probability
less than `1 / 4`, the sign has large inner product with the indicator of that event. Bessel's
inequality bounds the number of such coins by `4 * k`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel MeasureTheory Filter


open scoped RealInnerProductSpace

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}

/-- One outcome of the coin `H` has conditional probability less than a quarter given `A`. -/
@[expose] def Biased (m : MeasureRep.{u, v} M.carrier P) (A H : Set m.X) : Prop :=
  4 * m.μ.real (A ∩ H) < m.μ.real A ∨ 4 * m.μ.real (A ∩ Hᶜ) < m.μ.real A

private noncomputable def vector (m : MeasureRep.{u, v} M.carrier P) {A : Set m.X}
    (hA : MeasurableSet A) : Lp ℝ 2 m.μ :=
  indicatorConstLp 2 hA (measure_ne_top _ _) (1 : ℝ)

private theorem vector_inner {A B : Set m.X} (hA : MeasurableSet A) (hB : MeasurableSet B) :
    ⟪vector m hA, vector m hB⟫ = m.μ.real (A ∩ B) :=
  L2.real_inner_indicatorConstLp_one_indicatorConstLp_one hA hB

private noncomputable def sign (C : Coins m) (i : ZFSet.{u}) : Lp ℝ 2 m.μ :=
  (2 : ℝ) • vector m (C.meas i) - vector m MeasurableSet.univ

private theorem orthonormal_sign (C : Coins m) {ι : Type*} {f : ι → ZFSet.{u}}
    (hf : ∀ i, f i ∈ ZFSet.omega) (hi : Function.Injective f) :
    Orthonormal ℝ fun i ↦ sign C (f i) := by
  classical
  refine orthonormal_iff_ite.mpr fun i j ↦ ?_
  simp only [sign, inner_sub_left, inner_sub_right, real_inner_smul_left,
    real_inner_smul_right, vector_inner, Set.inter_univ, Set.univ_inter,
    probReal_univ, C.half _ (hf _)]
  split_ifs with he
  · subst j
    rw [Set.inter_self, C.half _ (hf _)]
    norm_num
  · rw [C.quarter _ (hf _) _ (hf _) (hi.ne he)]
    norm_num

private theorem bias_inner (C : Coins m) {i : ZFSet.{u}} {A : Set m.X} (hA : MeasurableSet A)
    (h : Biased m A (C.heads i)) : m.μ.real A / 2 ≤ ‖⟪sign C i, vector m hA⟫‖ := by
  rw [sign, inner_sub_left, real_inner_smul_left, vector_inner, vector_inner,
    Set.univ_inter, Set.inter_comm, Real.norm_eq_abs]
  rcases h with h | h
  · exact le_trans (by linarith) (neg_le_abs _)
  · have he := measureReal_inter_add_sdiff (μ := m.μ) (s := A) (C.meas i)
    rw [Set.sdiff_eq] at he
    exact le_trans (by linarith) (le_abs_self _)

/-- A positive event cannot bias many distinct coins. -/
theorem Coins.encard_biased (C : Coins m) {A : Set m.X} (hA : MeasurableSet A)
    {k : ℕ} (hpos : 1 < k * m.μ.real A) {ι : Type*} {s : Set ι} {f : ι → ZFSet.{u}}
    (hf : ∀ i ∈ s, f i ∈ ZFSet.omega) (hi : Set.InjOn f s)
    (hb : ∀ i ∈ s, Biased m A (C.heads (f i))) : s.encard ≤ ((4 * k : ℕ) : ℕ∞) := by
  classical
  refine encard_le_of_finsets fun t ht ↦ ?_
  have ho := orthonormal_sign C (f := fun i : t ↦ f i)
    (fun i ↦ hf i (ht _ i.property)) (fun i j he ↦
      Subtype.ext (hi (ht _ i.property) (ht _ j.property) he))
  have h₁ := ho.sum_inner_products_le (s := Finset.univ) (vector m hA)
  rw [← real_inner_self_eq_norm_sq, vector_inner, Set.inter_self] at h₁
  have h₂ : (t.card : ℝ) * (m.μ.real A / 2) ^ 2 ≤ m.μ.real A := by
    have h := Finset.sum_le_sum (s := Finset.univ) (f := fun _ : t ↦ (m.μ.real A / 2) ^ 2)
      (g := fun i : t ↦ ‖⟪sign C (f i), vector m hA⟫‖ ^ 2) (fun i _ ↦
        pow_le_pow_left₀ (by positivity) (bias_inner C hA (hb i (ht _ i.property))) 2)
    simpa using h.trans h₁
  have ha : 0 < m.μ.real A := pos_of_mul_pos_right (zero_lt_one.trans hpos) (Nat.cast_nonneg _)
  have h₃ : (t.card : ℝ) * m.μ.real A ≤ 4 := by
    apply le_of_mul_le_mul_right _ ha
    nlinarith
  have : (t.card : ℝ) ≤ 4 * k := by
    apply le_of_mul_le_mul_right _ ha
    nlinarith
  exact_mod_cast this

end TopologyByExample.Forcing.CaptureSmall
