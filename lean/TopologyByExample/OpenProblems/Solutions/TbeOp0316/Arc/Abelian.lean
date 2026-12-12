/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotientOnto
import TopologyByExample.OpenProblems.Solutions.CompactAbelian.PeterWeyl
import Mathlib.Algebra.Category.Grp.Injective

/-!
# Paths in compact abelian groups

Evaluation embeds a compact abelian group in a product of circles. Every abstract
circle-valued character on the group of continuous characters belongs to the image.
Indeed, a separating character on the quotient would give a finite integral relation
among the coordinates which the proposed point must respect. Now an infinite-order
coordinate allows a real-valued additive map on the dual by divisibility. Exponentiating
its scalar multiples traces a path in the evaluation image.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

open CompactAbelian

private theorem lift_character {G : Type} [CommGroup G] [TopologicalSpace G]
    [CompactSpace G] (φ : ContinuousMonoidHom G Circle →* Circle) :
    ∃ g : G, ∀ χ, χ g = φ χ := by
  let A := ContinuousMonoidHom G Circle
  let e := piHom (id : A → A)
  let S := (e : G →* (A → Circle)).range
  have hS : IsClosed (S : Set (A → Circle)) :=
    (isCompact_range e.continuous).isClosed
  let y : A → Circle := φ
  have hy : y ∈ S := by
    by_contra hn
    have hne : (QuotientGroup.mk y : (A → Circle) ⧸ S) ≠ 1 := by
      rwa [Ne, QuotientGroup.eq_one_iff]
    obtain ⟨ψ, hψ⟩ := charsSeparate_of_compact ((A → Circle) ⧸ S) _ hne
    let q : ContinuousMonoidHom (A → Circle) ((A → Circle) ⧸ S) :=
      ⟨QuotientGroup.mk' S, continuous_quot_mk⟩
    let ξ := ψ.comp q
    obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi
      (ContinuousMonoidHom.id Circle) exists_zpow_of_circle_char ξ
    have rel : (∏ χ ∈ F, χ ^ n χ : A) = 1 := by
      refine ContinuousMonoidHom.ext fun g ↦ ?_
      change evalHom g (∏ χ ∈ F, χ ^ n χ) = (1 : Circle)
      rw [map_prod]
      simp only [map_zpow, evalHom_apply]
      have he : q (e g) = 1 := (QuotientGroup.eq_one_iff _).mpr ⟨g, rfl⟩
      have hξ : ξ (e g) = 1 := by
        change ψ (q (e g)) = 1
        rw [he, map_one]
      rw [hF] at hξ
      exact hξ
    apply hψ
    change ξ y = 1
    rw [hF]
    have h := congrArg φ rel
    rw [map_one, map_prod] at h
    simp only [map_zpow] at h
    exact h
  obtain ⟨g, hg⟩ := hy
  exact ⟨g, congrFun hg⟩

private theorem real_coordinate {A : Type} [CommGroup A] (a : A) (ha : ¬ IsOfFinOrder a) :
    ∃ f : Additive A →ₗ[ℤ] ℝ, f (Additive.ofMul a) = Real.pi := by
  let i := LinearMap.toSpanSingleton ℤ (Additive A) (Additive.ofMul a)
  have hi : Function.Injective i := by
    intro n m h
    apply injective_zpow_iff_not_isOfFinOrder.mpr ha
    apply Additive.ofMul.injective
    rwa [ofMul_zpow, ofMul_zpow]
  let _ : Module.Injective ℤ ℝ := (Module.Baer.of_divisible ℝ).injective
  obtain ⟨f, hf⟩ := Module.Injective.out i hi (LinearMap.toSpanSingleton ℤ ℝ Real.pi)
  exact ⟨f, by simpa [i] using hf 1⟩

/-- An infinite-order character on a compact abelian group detects a nonconstant
path starting at the identity. -/
public theorem exists_path_abelian (G : Type) [CommGroup G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [T2Space G]
    (χ : ContinuousMonoidHom G Circle) (h : ∀ n : ℕ, n ≠ 0 → ∃ x : G, χ x ^ n ≠ 1) :
    ∃ γ : C(unitInterval, G), γ 0 = 1 ∧ γ 1 ≠ 1 := by
  have hχ : ¬ IsOfFinOrder χ := by
    intro hf
    obtain ⟨n, hn, he⟩ := hf.exists_pow_eq_one
    obtain ⟨x, hx⟩ := h n hn.ne'
    apply hx
    rw [← ContinuousMonoidHom.pow_apply, he]
    rfl
  obtain ⟨f, hf⟩ := real_coordinate χ hχ
  let A := ContinuousMonoidHom G Circle
  let φ (t : unitInterval) : A →* Circle :=
    { toFun := fun a ↦ Circle.exp (t.val * f (Additive.ofMul a))
      map_one' := by
        change Circle.exp (t.val * f 0) = 1
        rw [map_zero, mul_zero, Circle.exp_zero]
      map_mul' := fun a b ↦ by
        change Circle.exp (t.val * f (Additive.ofMul a + Additive.ofMul b)) = _
        rw [map_add, mul_add, Circle.exp_add] }
  choose g hg using fun t ↦ lift_character (φ t)
  have step (t : unitInterval) (a : A) :
      a (g t) = Circle.exp (t.val * f (Additive.ofMul a)) := hg t a
  let e := piHom (id : A → A)
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hn
    obtain ⟨a, ha⟩ := charsSeparate_of_compact G (x / y) (div_ne_one.mpr hn)
    exact ha (by rw [map_div, div_eq_one]; exact congrFun hxy a)
  have hc : Continuous g := by
    apply (e.continuous.isClosedEmbedding hinj).isEmbedding.continuous_iff.mpr
    refine continuous_pi fun a ↦ ?_
    change Continuous (fun t ↦ a (g t))
    simp_rw [step]
    exact Circle.exp.continuous.comp (continuous_subtypeVal.mul continuous_const)
  refine ⟨⟨g, hc⟩, ?_, ?_⟩
  · change g 0 = 1
    exact hinj (funext fun a ↦ show a (g 0) = a 1 by simp [step])
  · intro he
    change g 1 = 1 at he
    have ho := step 1 χ
    rw [he, map_one, hf, (show (1 : unitInterval).val = 1 from rfl), one_mul] at ho
    have hh := congrArg (fun z : Circle ↦ (z : ℂ)) ho
    simp only [Circle.coe_one, Circle.coe_exp, Complex.exp_pi_mul_I] at hh
    norm_num at hh

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
