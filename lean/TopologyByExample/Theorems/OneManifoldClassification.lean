/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.ExistingCharacterisations
public import TopologyByExample.Theorems.TargetSpaceClosures

/-!
# Classification of connected 1-manifolds (with and without boundary)

Proves that every nonempty connected second-countable Hausdorff space locally modelled on
`[0, ∞)` is homeomorphic to `[0, 1]`, `[0, 1)`, `ℝ`, or `Circle`, and deduces the individual
topological characterisations of:

* connected 1-manifolds (`ℝ` or `Circle`),
* compact connected 1-manifolds (`Circle`),
* non-compact connected 1-manifolds (`ℝ`),
* compact connected 1-manifolds with nonempty boundary (`[0, 1]`),
* non-compact connected 1-manifolds with nonempty boundary (`[0, 1)`).

Also exports `homeomorphCircleOfTwoArcs`, which glues two closed arcs meeting at their endpoints
into `Circle` (reused for Moore's cut-point characterisation of `Circle`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Characterisations

universe u

/-! ### Gluing two closed arcs into `Circle` -/

section GlueTwoArcs

private lemma exp_pi_mul_I_eq_iff {θ₁ θ₂ : ℝ} (h1 : θ₁ ∈ Ico (0 : ℝ) 2)
    (h2 : θ₂ ∈ Ico (0 : ℝ) 2)
    (heq : Complex.exp ((Real.pi * θ₁ : ℝ) * Complex.I) =
      Complex.exp ((Real.pi * θ₂ : ℝ) * Complex.I)) : θ₁ = θ₂ := by
  rw [Complex.exp_eq_exp_iff_exists_int] at heq
  obtain ⟨k, hk⟩ := heq
  have him := congrArg Complex.im hk
  simp only [Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.I_im, mul_one,
    Complex.ofReal_im, Complex.I_re, mul_zero, add_zero, sub_zero, Complex.add_im,
    Complex.intCast_re, Complex.intCast_im, Complex.re_ofNat, Complex.im_ofNat, zero_mul] at him
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  have hdiff : θ₁ - θ₂ = 2 * (k : ℝ) := by
    have : Real.pi * (θ₁ - θ₂) = Real.pi * (2 * (k : ℝ)) := by linarith
    exact mul_left_cancel₀ hpi this
  have hk0 : k = 0 := by
    have hlt : -(2 : ℝ) < 2 * (k : ℝ) := by linarith [h1.1, h2.2]
    have hgt : 2 * (k : ℝ) < 2 := by linarith [h1.2, h2.1]
    have hkl : (-1 : ℤ) < k := by
      have : ((-1 : ℤ) : ℝ) < (k : ℝ) := by norm_num; linarith
      exact_mod_cast this
    have hku : k < (1 : ℤ) := by
      have : (k : ℝ) < ((1 : ℤ) : ℝ) := by norm_num; linarith
      exact_mod_cast this
    omega
  subst hk0
  have : θ₁ - θ₂ = 0 := by simpa using hdiff
  linarith

private lemma circle_surj_exp_pi (z : Circle) :
    ∃ θ ∈ Ico (0 : ℝ) 2,
      (⟨Complex.exp ((Real.pi * θ : ℝ) * Complex.I), by
        simp only [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk,
          mem_sphere_zero_iff_norm]
        exact Complex.norm_exp_ofReal_mul_I _⟩ : Circle) = z := by
  have hz : (z : ℂ) ≠ 0 := by
    intro h0
    have h1 : ‖(z : ℂ)‖ = 1 := mem_sphere_zero_iff_norm.1 z.property
    simp [h0] at h1
  let a : ℝ := Complex.arg (z : ℂ)
  have ha1 : -Real.pi < a := Complex.neg_pi_lt_arg _
  have ha2 : a ≤ Real.pi := Complex.arg_le_pi _
  let θ : ℝ := if 0 ≤ a then a / Real.pi else (a + 2 * Real.pi) / Real.pi
  have hpi : 0 < Real.pi := Real.pi_pos
  have hθ : θ ∈ Ico (0 : ℝ) 2 := by
    dsimp only [θ]
    split_ifs with h0
    · exact ⟨div_nonneg h0 hpi.le, (div_lt_iff₀ hpi).2 (by linarith)⟩
    · exact ⟨div_nonneg (by linarith) hpi.le, (div_lt_iff₀ hpi).2 (by linarith)⟩
  refine ⟨θ, hθ, Subtype.ext ?_⟩
  have hnorm : ‖(z : ℂ)‖ = 1 := mem_sphere_zero_iff_norm.1 z.property
  have hpolar : Complex.exp ((a : ℂ) * Complex.I) = (z : ℂ) := by
    have := Complex.norm_mul_exp_arg_mul_I (z : ℂ)
    simpa [a, hnorm] using this
  dsimp only [θ]
  split_ifs with h0
  · have heq : Real.pi * (a / Real.pi) = a := mul_div_cancel₀ a (ne_of_gt hpi)
    simpa [heq] using hpolar
  · have heq : Real.pi * ((a + 2 * Real.pi) / Real.pi) = a + 2 * Real.pi :=
      mul_div_cancel₀ _ (ne_of_gt hpi)
    rw [heq]
    have hadd : ((a + 2 * Real.pi : ℝ) : ℂ) * Complex.I =
        (a : ℂ) * Complex.I + 2 * Real.pi * Complex.I := by push_cast; ring
    rw [hadd, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one]
    exact hpolar

/-- Gluing lemma: a space covered by two closed subspaces `A` and `B`, each homeomorphic to
`[0, 1]`, that intersect in exactly their two endpoints (in opposite order) is homeomorphic to
`Circle`. -/
theorem homeomorphCircleOfTwoArcs {Y : Type u} [TopologicalSpace Y]
    {A B : Set Y} (hAcl : IsClosed A) (hBcl : IsClosed B) (hcov : A ∪ B = univ)
    {p₁ p₂ : Y} (hp₁A : p₁ ∈ A) (hp₂A : p₂ ∈ A) (hp₁B : p₁ ∈ B) (hp₂B : p₂ ∈ B)
    (hinter : A ∩ B = {p₁, p₂})
    (eA : A ≃ₜ Icc (0 : ℝ) 1) (eB : B ≃ₜ Icc (0 : ℝ) 1)
    (heA1 : (eA ⟨p₁, hp₁A⟩).val = 0) (heA2 : (eA ⟨p₂, hp₂A⟩).val = 1)
    (heB1 : (eB ⟨p₁, hp₁B⟩).val = 1) (heB2 : (eB ⟨p₂, hp₂B⟩).val = 0) :
    Nonempty (Y ≃ₜ Circle) := by
  classical
  have hAcomp : IsCompact A := isCompact_iff_compactSpace.2 eA.symm.compactSpace
  have hBcomp : IsCompact B := isCompact_iff_compactSpace.2 eB.symm.compactSpace
  have : CompactSpace Y := isCompact_univ_iff.1 (hcov ▸ hAcomp.union hBcomp)
  let mkC : ℝ → Circle := fun θ ↦
    ⟨Complex.exp ((Real.pi * θ : ℝ) * Complex.I), by
      simp only [Submonoid.unitSphere, Submonoid.mem_mk, Subsemigroup.mem_mk,
        mem_sphere_zero_iff_norm]
      exact Complex.norm_exp_ofReal_mul_I _⟩
  have hmkC_cont : Continuous mkC := by
    refine Continuous.subtype_mk ?_ _
    exact Complex.continuous_exp.comp
      ((Complex.continuous_ofReal.comp (continuous_const.mul continuous_id)).mul continuous_const)
  let f : Y → Circle := fun y ↦
    if hy : y ∈ A then mkC (eA ⟨y, hy⟩).val else
      if hyB : y ∈ B then mkC (1 + (eB ⟨y, hyB⟩).val) else mkC 0
  have hfA : ∀ y (hy : y ∈ A), f y = mkC (eA ⟨y, hy⟩).val := fun y hy ↦ by
    simp only [f, dite_eq_left hy]
  have hfB : ∀ y (hy : y ∈ B), f y = mkC (1 + (eB ⟨y, hy⟩).val) := fun y hy ↦ by
    by_cases hyA : y ∈ A
    · have hmem : y ∈ ({p₁, p₂} : Set Y) := hinter ▸ ⟨hyA, hy⟩
      rcases hmem with hy_eq | hy_eq
      · rw [hfA y hyA]
        have h1 : (eA ⟨y, hyA⟩).val = 0 := by
          have : (⟨y, hyA⟩ : A) = ⟨p₁, hp₁A⟩ := Subtype.ext hy_eq
          rw [this, heA1]
        have h2 : (eB ⟨y, hy⟩).val = 1 := by
          have : (⟨y, hy⟩ : B) = ⟨p₁, hp₁B⟩ := Subtype.ext hy_eq
          rw [this, heB1]
        rw [h1, h2]
        apply Subtype.ext
        change Complex.exp ((Real.pi * 0 : ℝ) * Complex.I) =
          Complex.exp ((Real.pi * (1 + 1) : ℝ) * Complex.I)
        simp only [mul_zero, Complex.ofReal_zero, zero_mul, Complex.exp_zero]
        have h2pi : ((Real.pi * (1 + 1) : ℝ) : ℂ) * Complex.I = 2 * Real.pi * Complex.I := by
          push_cast; ring
        rw [h2pi, Complex.exp_two_pi_mul_I]
      · rw [hfA y hyA]
        have h1 : (eA ⟨y, hyA⟩).val = 1 := by
          have : (⟨y, hyA⟩ : A) = ⟨p₂, hp₂A⟩ := Subtype.ext hy_eq
          rw [this, heA2]
        have h2 : (eB ⟨y, hy⟩).val = 0 := by
          have : (⟨y, hy⟩ : B) = ⟨p₂, hp₂B⟩ := Subtype.ext hy_eq
          rw [this, heB2]
        rw [h1, h2]
        congr 1; ring
    · simp only [f, dite_eq_right hyA, dite_eq_left hy]
  have hf_cont : Continuous f := by
    rw [continuous_iff_isClosed]
    intro S hS
    have heq : f ⁻¹' S = (A ∩ f ⁻¹' S) ∪ (B ∩ f ⁻¹' S) := by
      ext y; constructor
      · intro hy
        have hmem : y ∈ A ∪ B := hcov ▸ mem_univ y
        rcases hmem with hA | hB
        · exact Or.inl ⟨hA, hy⟩
        · exact Or.inr ⟨hB, hy⟩
      · rintro (⟨_, hy⟩ | ⟨_, hy⟩) <;> exact hy
    rw [heq]
    refine IsClosed.union ?_ ?_
    · have h1 : IsClosed (Subtype.val ⁻¹' (f ⁻¹' S) : Set A) := by
        have hcomp : (f ∘ (Subtype.val : A → Y)) = fun a ↦ mkC (eA a).val :=
          funext fun a ↦ hfA a.val a.property
        have hcontA : Continuous (f ∘ (Subtype.val : A → Y)) := by
          rw [hcomp]
          exact hmkC_cont.comp (continuous_subtypeVal.comp eA.continuous)
        exact hS.preimage hcontA
      have h2 : A ∩ f ⁻¹' S = Subtype.val '' (Subtype.val ⁻¹' (f ⁻¹' S) : Set A) := by
        ext y; simp
      rw [h2]
      exact hAcl.isClosedEmbedding_subtypeVal.isClosedMap _ h1
    · have h1 : IsClosed (Subtype.val ⁻¹' (f ⁻¹' S) : Set B) := by
        have hcomp : (f ∘ (Subtype.val : B → Y)) = fun b ↦ mkC (1 + (eB b).val) :=
          funext fun b ↦ hfB b.val b.property
        have hcontB : Continuous (f ∘ (Subtype.val : B → Y)) := by
          rw [hcomp]
          exact hmkC_cont.comp (continuous_const.add (continuous_subtypeVal.comp eB.continuous))
        exact hS.preimage hcontB
      have h2 : B ∩ f ⁻¹' S = Subtype.val '' (Subtype.val ⁻¹' (f ⁻¹' S) : Set B) := by
        ext y; simp
      rw [h2]
      exact hBcl.isClosedEmbedding_subtypeVal.isClosedMap _ h1
  have hθ_of : ∀ y : Y, ∃ θ ∈ Ico (0 : ℝ) 2, f y = mkC θ ∧
      (θ < 1 → ∃ hy : y ∈ A, (eA ⟨y, hy⟩).val = θ) ∧
      (1 ≤ θ → ∃ hy : y ∈ B, 1 + (eB ⟨y, hy⟩).val = θ) := fun y ↦ by
    have hmem : y ∈ A ∪ B := hcov ▸ mem_univ y
    rcases hmem with hyA | hyB
    · by_cases h1 : (eA ⟨y, hyA⟩).val = 1
      · have hy_eq : y = p₂ := by
          have : eA ⟨y, hyA⟩ = eA ⟨p₂, hp₂A⟩ := Subtype.ext (h1.trans heA2.symm)
          exact congrArg Subtype.val (eA.injective this)
        refine ⟨1, ⟨by norm_num, by norm_num⟩, by rw [hfA y hyA, h1],
          fun h ↦ (lt_irrefl 1 h).elim, fun _ ↦ ⟨hy_eq ▸ hp₂B, by subst hy_eq; rw [heB2]; ring⟩⟩
      · have hlt : (eA ⟨y, hyA⟩).val < 1 := lt_of_le_of_ne (eA ⟨y, hyA⟩).property.2 h1
        refine ⟨(eA ⟨y, hyA⟩).val, ⟨(eA ⟨y, hyA⟩).property.1, by linarith⟩, hfA y hyA,
          fun _ ↦ ⟨hyA, rfl⟩, fun h ↦ (not_lt_of_ge h hlt).elim⟩
    · by_cases h1 : (eB ⟨y, hyB⟩).val = 1
      · have hy_eq : y = p₁ := by
          have : eB ⟨y, hyB⟩ = eB ⟨p₁, hp₁B⟩ := Subtype.ext (h1.trans heB1.symm)
          exact congrArg Subtype.val (eB.injective this)
        have hyA : y ∈ A := hy_eq ▸ hp₁A
        have hA0 : (eA ⟨y, hyA⟩).val = 0 := by
          have : (⟨y, hyA⟩ : A) = ⟨p₁, hp₁A⟩ := Subtype.ext hy_eq
          rw [this, heA1]
        refine ⟨0, ⟨le_rfl, by norm_num⟩, by rw [hfA y hyA, hA0],
          fun _ ↦ ⟨hyA, hA0⟩, fun h ↦ by norm_num at h⟩
      · have hlt : (eB ⟨y, hyB⟩).val < 1 := lt_of_le_of_ne (eB ⟨y, hyB⟩).property.2 h1
        refine ⟨1 + (eB ⟨y, hyB⟩).val, ⟨by linarith [(eB ⟨y, hyB⟩).property.1], by linarith⟩,
          hfB y hyB, fun h ↦ by linarith [(eB ⟨y, hyB⟩).property.1], fun _ ↦ ⟨hyB, rfl⟩⟩
  have hf_bij : Function.Bijective f := by
    refine ⟨?_, ?_⟩
    · intro y₁ y₂ heq
      obtain ⟨θ₁, hθ₁, hf1, hlt1, hge1⟩ := hθ_of y₁
      obtain ⟨θ₂, hθ₂, hf2, hlt2, hge2⟩ := hθ_of y₂
      have hθ : θ₁ = θ₂ := exp_pi_mul_I_eq_iff hθ₁ hθ₂
        (congrArg Subtype.val (hf1.symm.trans (heq.trans hf2)))
      subst hθ
      rcases lt_or_ge θ₁ 1 with hlt | hge
      · obtain ⟨hy1, h1⟩ := hlt1 hlt
        obtain ⟨hy2, h2⟩ := hlt2 hlt
        exact congrArg Subtype.val (eA.injective (Subtype.ext (h1.trans h2.symm)))
      · obtain ⟨hy1, h1⟩ := hge1 hge
        obtain ⟨hy2, h2⟩ := hge2 hge
        have hsub : (eB ⟨y₁, hy1⟩).val = (eB ⟨y₂, hy2⟩).val := by linarith
        exact congrArg Subtype.val (eB.injective (Subtype.ext hsub))
    · intro z
      obtain ⟨θ, hθ, rfl⟩ := circle_surj_exp_pi z
      rcases le_or_gt θ 1 with hle | hgt
      · let a := eA.symm ⟨θ, hθ.1, hle⟩
        refine ⟨a.val, ?_⟩
        rw [hfA a.val a.property]
        have hval : (eA a).val = θ := congrArg Subtype.val (eA.apply_symm_apply ⟨θ, hθ.1, hle⟩)
        rw [hval]
      · let b := eB.symm ⟨θ - 1, by linarith, by linarith [hθ.2]⟩
        refine ⟨b.val, ?_⟩
        rw [hfB b.val b.property]
        have hval : (eB b).val = θ - 1 :=
          congrArg Subtype.val (eB.apply_symm_apply ⟨θ - 1, by linarith, by linarith [hθ.2]⟩)
        rw [hval, add_sub_cancel]
  exact ⟨hf_cont.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hf_bij)⟩

end GlueTwoArcs

/-! ### Bounded intervals and 1D monotonicity -/

section IntervalHelpers

/-- A bounded interval in `ℝ` with left endpoint `a < b` and booleans recording whether each
endpoint is included. -/
private structure IntervalSpec where
  a : ℝ
  b : ℝ
  hab : a < b
  incL : Bool
  incR : Bool

private def IntervalSpec.set (I : IntervalSpec) : Set ℝ :=
  {t : ℝ | (if I.incL then I.a ≤ t else I.a < t) ∧ (if I.incR then t ≤ I.b else t < I.b)}

private lemma IntervalSpec.Ioo_subset (I : IntervalSpec) : Ioo I.a I.b ⊆ I.set := by
  intro t ⟨h1, h2⟩
  refine ⟨?_, ?_⟩
  · cases I.incL <;> simp [h1, h1.le]
  · cases I.incR <;> simp [h2, h2.le]

private lemma IntervalSpec.subset_Icc (I : IntervalSpec) : I.set ⊆ Icc I.a I.b := by
  intro t ⟨h1, h2⟩
  refine ⟨?_, ?_⟩
  · cases hL : I.incL
    · simp only [hL, Bool.false_eq_true, ↓reduceIte] at h1; exact h1.le
    · simp only [hL, ↓reduceIte] at h1; exact h1
  · cases hR : I.incR
    · simp only [hR, Bool.false_eq_true, ↓reduceIte] at h2; exact h2.le
    · simp only [hR, ↓reduceIte] at h2; exact h2

private lemma IntervalSpec.mem_left_iff (I : IntervalSpec) : I.a ∈ I.set ↔ I.incL = true := by
  cases h : I.incL <;> cases I.incR <;> simp [IntervalSpec.set, h, I.hab, I.hab.le]

private lemma IntervalSpec.mem_right_iff (I : IntervalSpec) : I.b ∈ I.set ↔ I.incR = true := by
  cases I.incL <;> cases h : I.incR <;> simp [IntervalSpec.set, h, I.hab, I.hab.le]

private lemma IntervalSpec.ordConnected (I : IntervalSpec) : I.set.OrdConnected := by
  refine ⟨fun x hx y hy z hz ↦ ⟨?_, ?_⟩⟩
  · cases hL : I.incL
    · simp only [IntervalSpec.set, hL, Bool.false_eq_true, ↓reduceIte, mem_ofPred_eq] at hx ⊢
      exact lt_of_lt_of_le hx.1 hz.1
    · simp only [IntervalSpec.set, hL, ↓reduceIte, mem_ofPred_eq] at hx ⊢
      exact le_trans hx.1 hz.1
  · cases hR : I.incR
    · simp only [IntervalSpec.set, hR, Bool.false_eq_true, ↓reduceIte, mem_ofPred_eq] at hy ⊢
      exact lt_of_le_of_lt hz.2 hy.2
    · simp only [IntervalSpec.set, hR, ↓reduceIte, mem_ofPred_eq] at hy ⊢
      exact le_trans hz.2 hy.2

private lemma IntervalSpec.isPreconnected (I : IntervalSpec) : IsPreconnected I.set :=
  I.ordConnected.isPreconnected

private def IntervalSpec.neg (I : IntervalSpec) : IntervalSpec where
  a := -I.b
  b := -I.a
  hab := neg_lt_neg I.hab
  incL := I.incR
  incR := I.incL

private noncomputable def IntervalSpec.negHomeo (I : IntervalSpec) : I.set ≃ₜ I.neg.set where
  toFun := fun t ↦ ⟨-t.val, by
    rcases t.property with ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · cases hR : I.incR <;> simp [IntervalSpec.neg, hR] at h2 ⊢ <;> linarith
    · cases hL : I.incL <;> simp [IntervalSpec.neg, hL] at h1 ⊢ <;> linarith⟩
  invFun := fun t ↦ ⟨-t.val, by
    rcases t.property with ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · cases hL : I.incL <;> simp [IntervalSpec.neg, hL] at h2 ⊢ <;> linarith
    · cases hR : I.incR <;> simp [IntervalSpec.neg, hR] at h1 ⊢ <;> linarith⟩
  left_inv := fun t ↦ Subtype.ext (neg_neg t.val)
  right_inv := fun t ↦ Subtype.ext (neg_neg t.val)
  continuous_toFun := continuous_subtypeVal.neg.subtype_mk _
  continuous_invFun := continuous_subtypeVal.neg.subtype_mk _

private noncomputable def IntervalSpec.homeomorphUnitInterval (I : IntervalSpec)
    (hL : I.incL = true) (hR : I.incR = true) : I.set ≃ₜ unitInterval := by
  have hd : 0 < I.b - I.a := sub_pos.2 I.hab
  have heq : I.set = Icc I.a I.b := by ext t; simp [IntervalSpec.set, hL, hR]
  refine (Homeomorph.setCongr heq).trans {
    toFun := fun x ↦ ⟨(x.val - I.a) / (I.b - I.a),
      div_nonneg (sub_nonneg.2 x.property.1) hd.le,
      (div_le_one hd).2 (sub_le_sub_right x.property.2 I.a)⟩
    invFun := fun t ↦ ⟨I.a + t.val * (I.b - I.a),
      le_add_of_nonneg_right (mul_nonneg t.property.1 hd.le),
      by nlinarith [t.property.2, hd]⟩
    left_inv := fun x ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    right_inv := fun t ↦ Subtype.ext (by dsimp only; field_simp [ne_of_gt hd]; ring)
    continuous_toFun := ((continuous_subtypeVal.sub continuous_const).div_const _).subtype_mk _
    continuous_invFun :=
      (continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _ }

/-- Helper: triple monotonicity lemma for injective continuous functions on an open interval. -/
private lemma triple_mono_on_Ioo {u v : ℝ} {f : ℝ → ℝ}
    (hf : ContinuousOn f (Ioo u v)) (hinj : InjOn f (Ioo u v))
    {x y z : ℝ} (hx : x ∈ Ioo u v) (hy : y ∈ Ioo u v) (hz : z ∈ Ioo u v)
    (hxy : x < y) (hyz : y < z) :
    (f x < f y ∧ f y < f z) ∨ (f z < f y ∧ f y < f x) := by
  have hxy_sub : Icc x y ⊆ Ioo u v :=
    fun t ht ↦ ⟨lt_of_lt_of_le hx.1 ht.1, lt_of_le_of_lt ht.2 hy.2⟩
  have hyz_sub : Icc y z ⊆ Ioo u v :=
    fun t ht ↦ ⟨lt_of_lt_of_le hy.1 ht.1, lt_of_le_of_lt ht.2 hz.2⟩
  have hne_xy : f x ≠ f y := fun h ↦ ne_of_lt hxy (hinj hx hy h)
  have hne_yz : f y ≠ f z := fun h ↦ ne_of_lt hyz (hinj hy hz h)
  have hne_xz : f x ≠ f z := fun h ↦ ne_of_lt (hxy.trans hyz) (hinj hx hz h)
  rcases lt_or_gt_of_ne hne_xy with h1 | h1 <;> rcases lt_or_gt_of_ne hne_yz with h2 | h2
  · exact Or.inl ⟨h1, h2⟩
  · exfalso
    rcases lt_or_gt_of_ne hne_xz with h3 | h3
    · obtain ⟨w, hw, hfw⟩ := intermediate_value_Icc hxy.le (hf.mono hxy_sub) ⟨h3.le, h2.le⟩
      linarith [hw.2, hinj (hxy_sub hw) hz hfw]
    · obtain ⟨w, hw, hfw⟩ := intermediate_value_Icc' hyz.le (hf.mono hyz_sub) ⟨h3.le, h1.le⟩
      linarith [hw.1, hinj (hyz_sub hw) hx hfw]
  · exfalso
    rcases lt_or_gt_of_ne hne_xz with h3 | h3
    · obtain ⟨w, hw, hfw⟩ := intermediate_value_Icc hyz.le (hf.mono hyz_sub) ⟨h1.le, h3.le⟩
      linarith [hw.1, hinj (hyz_sub hw) hx hfw]
    · obtain ⟨w, hw, hfw⟩ := intermediate_value_Icc' hxy.le (hf.mono hxy_sub) ⟨h2.le, h3.le⟩
      linarith [hw.2, hinj (hxy_sub hw) hz hfw]
  · exact Or.inr ⟨h2, h1⟩

/-- Any continuous injective function on `Ioo u v` is strictly monotone or strictly antitone. -/
private theorem strictMono_or_strictAnti_on_Ioo {u v : ℝ} {f : ℝ → ℝ}
    (hf : ContinuousOn f (Ioo u v)) (hinj : InjOn f (Ioo u v)) :
    StrictMonoOn f (Ioo u v) ∨ StrictAntiOn f (Ioo u v) := by
  by_cases hne : ∃ a ∈ Ioo u v, ∃ b ∈ Ioo u v, a < b
  · obtain ⟨a, ha, b, hb, hab⟩ := hne
    have hfab : f a ≠ f b := fun h ↦ ne_of_lt hab (hinj ha hb h)
    have hpair : ∀ p ∈ Ioo u v, ∀ q ∈ Ioo u v, ∀ r ∈ Ioo u v, p < q → q < r →
        (f p < f q ↔ f q < f r) ∧ (f p < f q ↔ f p < f r) := by
      intro p hp q hq r hr hpq hqr
      rcases triple_mono_on_Ioo hf hinj hp hq hr hpq hqr with ⟨h1, h2⟩ | ⟨h1, h2⟩
      · exact ⟨⟨fun _ ↦ h2, fun _ ↦ h1⟩, ⟨fun _ ↦ h1.trans h2, fun _ ↦ h1⟩⟩
      · exact ⟨⟨fun h ↦ (lt_asymm h h2).elim, fun h ↦ (lt_asymm h h1).elim⟩,
          ⟨fun h ↦ (lt_asymm h h2).elim, fun h ↦ (lt_asymm h (h1.trans h2)).elim⟩⟩
    have hstepL : ∀ p ∈ Ioo u v, ∀ q ∈ Ioo u v, ∀ r ∈ Ioo u v, p < q → p < r →
        (f p < f q ↔ f p < f r) := by
      intro p hp q hq r hr hpq hpr
      rcases lt_trichotomy q r with hqr | rfl | hrq
      · exact (hpair p hp q hq r hr hpq hqr).2
      · rfl
      · exact (hpair p hp r hr q hq hpr hrq).2.symm
    have hstepR : ∀ p ∈ Ioo u v, ∀ q ∈ Ioo u v, ∀ r ∈ Ioo u v, p < r → q < r →
        (f p < f r ↔ f q < f r) := by
      intro p hp q hq r hr hpr hqr
      rcases lt_trichotomy p q with hpq | rfl | hqp
      · exact (hpair p hp q hq r hr hpq hqr).2.symm.trans (hpair p hp q hq r hr hpq hqr).1
      · rfl
      · exact ((hpair q hq p hp r hr hqp hpr).2.symm.trans (hpair q hq p hp r hr hqp hpr).1).symm
    have hsame : ∀ x ∈ Ioo u v, ∀ y ∈ Ioo u v, x < y → (f a < f b ↔ f x < f y) := by
      intro x hx y hy hxy
      rcases lt_trichotomy a x with hax | rfl | hxa
      · exact (hstepL a ha b hb y hy hab (hax.trans hxy)).trans
          (hstepR a ha x hx y hy (hax.trans hxy) hxy)
      · exact hstepL a ha b hb y hy hab hxy
      · exact ((hstepL x hx y hy b hb hxy (hxa.trans hab)).trans
          (hstepR x hx a ha b hb (hxa.trans hab) hab)).symm
    rcases lt_or_gt_of_ne hfab with h | h
    · exact Or.inl fun x hx y hy hxy ↦ (hsame x hx y hy hxy).1 h
    · exact Or.inr fun x hx y hy hxy ↦ lt_of_le_of_ne
        (not_lt.1 fun h' ↦ lt_asymm h ((hsame x hx y hy hxy).2 h'))
        (fun heq ↦ ne_of_lt hxy (hinj hx hy heq.symm))
  · push Not at hne
    exact Or.inl fun x hx y hy hxy ↦ (not_le_of_gt hxy (hne x hx y hy)).elim

/-- The interval-component of `x₀ ∈ O` inside an open subset `O` of `I.set`. -/
private def intervalComp (O : Set ℝ) (x₀ : ℝ) : Set ℝ :=
  {t ∈ O | Icc (min x₀ t) (max x₀ t) ⊆ O}

private lemma intervalComp_ordConnected {O : Set ℝ} (x₀ : ℝ) :
    (intervalComp O x₀).OrdConnected := ⟨fun x hx y hy z hz ↦ by
  have hsub : Icc (min x₀ z) (max x₀ z) ⊆ O := fun w hw ↦ by
    rcases le_total w x₀ with hwx | hxw
    · exact hx.2 ⟨le_trans (min_le_min_left x₀ hz.1) hw.1, le_trans hwx (le_max_left _ _)⟩
    · exact hy.2 ⟨le_trans (min_le_left _ _) hxw, le_trans hw.2 (max_le_max_left x₀ hz.2)⟩
  exact ⟨hsub ⟨min_le_right _ _, le_max_right _ _⟩, hsub⟩⟩

private lemma intervalComp_eq_of_mem {O : Set ℝ} {x₀ y₀ : ℝ}
    (hy₀ : y₀ ∈ intervalComp O x₀) : intervalComp O y₀ = intervalComp O x₀ := by
  have hsub_union : ∀ a b t w : ℝ, w ∈ Icc (min a t) (max a t) →
      w ∈ Icc (min a b) (max a b) ∨ w ∈ Icc (min b t) (max b t) := fun a b t w ⟨h1, h2⟩ ↦ by
    rcases le_total w b with hwb | hbw
    · rcases le_or_gt a w with haw | hwa
      · exact Or.inl ⟨le_trans (min_le_left a b) haw, le_trans hwb (le_max_right a b)⟩
      · have htw : t ≤ w := by
          rcases le_total t a with hta | hat
          · rwa [min_eq_right hta] at h1
          · rw [min_eq_left hat] at h1; linarith
        exact Or.inr ⟨le_trans (min_le_right b t) htw, le_trans hwb (le_max_left b t)⟩
    · rcases le_or_gt w a with hwa | haw
      · exact Or.inl ⟨le_trans (min_le_right a b) hbw, le_trans hwa (le_max_left a b)⟩
      · have hwt : w ≤ t := by
          rcases le_total a t with hat | hta
          · rwa [max_eq_right hat] at h2
          · rw [max_eq_left hta] at h2; linarith
        exact Or.inr ⟨le_trans (min_le_left b t) hbw, le_trans hwt (le_max_right b t)⟩
  have htrans : ∀ {a b : ℝ}, b ∈ intervalComp O a → intervalComp O b ⊆ intervalComp O a := by
    intro a b hb t ht
    refine ⟨ht.1, fun w hw ↦ ?_⟩
    rcases hsub_union a b t w hw with h1 | h2
    · exact hb.2 h1
    · exact ht.2 h2
  have hx₀ : x₀ ∈ intervalComp O y₀ := by
    refine ⟨hy₀.2 ⟨min_le_left _ _, le_max_left _ _⟩, ?_⟩
    rw [min_comm, max_comm]
    exact hy₀.2
  exact subset_antisymm (htrans hy₀) (htrans hx₀)

/-- Endpoints of an interval-component of an open subset `O ⊆ I.set`. -/
private lemma intervalComp_bounds (I : IntervalSpec) {O : Set ℝ} (hOsub : O ⊆ I.set)
    (hOopen : IsOpen (Subtype.val ⁻¹' O : Set I.set)) {x₀ : ℝ} (hx₀ : x₀ ∈ O) :
    let C := intervalComp O x₀
    let u := sInf C
    let v := sSup C
    I.a ≤ u ∧ u < v ∧ v ≤ I.b ∧
      Ioo u v ⊆ C ∧ C ⊆ Icc u v ∧ x₀ ∈ C ∧
      (u ∈ C ↔ u = I.a ∧ I.a ∈ O) ∧
      (v ∈ C ↔ v = I.b ∧ I.b ∈ O) := by
  intro C u v
  have hx₀C : x₀ ∈ C := ⟨hx₀, by simp [hx₀]⟩
  have hCsub : C ⊆ O := fun _ h ↦ h.1
  have hCIcc : C ⊆ Icc I.a I.b := (hCsub.trans hOsub).trans I.subset_Icc
  have hCne : C.Nonempty := ⟨x₀, hx₀C⟩
  have hCbb : BddBelow C := ⟨I.a, fun _ h ↦ (hCIcc h).1⟩
  have hCba : BddAbove C := ⟨I.b, fun _ h ↦ (hCIcc h).2⟩
  have hau : I.a ≤ u := le_csInf hCne fun _ h ↦ (hCIcc h).1
  have hvb : v ≤ I.b := csSup_le hCne fun _ h ↦ (hCIcc h).2
  have hopen_ball : ∀ y ∈ O, ∃ ε > 0, ∀ t ∈ I.set, |t - y| < ε → t ∈ O := by
    intro y hy
    rw [isOpen_induced_iff] at hOopen
    obtain ⟨W, hWo, hWeq⟩ := hOopen
    have hyW : y ∈ W := by
      have : (⟨y, hOsub hy⟩ : I.set) ∈ Subtype.val ⁻¹' W := by rw [hWeq]; exact hy
      exact this
    obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hWo y hyW
    refine ⟨ε, hεpos, fun t ht hdist ↦ ?_⟩
    have htW : t ∈ W := hεsub (by rwa [Metric.mem_ball, Real.dist_eq])
    have : (⟨t, ht⟩ : I.set) ∈ Subtype.val ⁻¹' O := by rw [← hWeq]; exact htW
    exact this
  have huv : u < v := by
    obtain ⟨ε, hεpos, hε⟩ := hopen_ball x₀ hx₀
    have hx₀I : x₀ ∈ Icc I.a I.b := I.subset_Icc (hOsub hx₀)
    by_cases hlt : x₀ < I.b
    · let δ := min (ε / 2) ((I.b - x₀) / 2)
      have hδpos : 0 < δ := lt_min (half_pos hεpos) (half_pos (sub_pos.2 hlt))
      have hδ1 : δ ≤ ε / 2 := min_le_left _ _
      have hδ2 : δ ≤ (I.b - x₀) / 2 := min_le_right _ _
      have hsub : Icc x₀ (x₀ + δ) ⊆ O := fun t ht ↦ hε t
        (I.ordConnected.out (hOsub hx₀)
          (I.Ioo_subset (⟨by linarith [hx₀I.1, hδpos], by linarith [hδ2]⟩ : x₀ + δ ∈ Ioo I.a I.b))
          ⟨ht.1, ht.2⟩)
        (by rw [abs_of_nonneg (sub_nonneg.2 ht.1)]; linarith [ht.2, hδ1])
      have hmem : x₀ + δ ∈ C := ⟨hsub ⟨by linarith, le_rfl⟩, by
        rw [min_eq_left (by linarith), max_eq_right (by linarith)]; exact hsub⟩
      exact (csInf_le hCbb hx₀C).trans_lt (lt_of_lt_of_le (by linarith) (le_csSup hCba hmem))
    · have hx₀eq : x₀ = I.b := le_antisymm hx₀I.2 (not_lt.1 hlt)
      let δ := min (ε / 2) ((I.b - I.a) / 2)
      have hδpos : 0 < δ := lt_min (half_pos hεpos) (half_pos (sub_pos.2 I.hab))
      have hδ1 : δ ≤ ε / 2 := min_le_left _ _
      have hδ2 : δ ≤ (I.b - I.a) / 2 := min_le_right _ _
      have hsub : Icc (x₀ - δ) x₀ ⊆ O := fun t ht ↦ hε t
        (I.ordConnected.out
          (I.Ioo_subset (⟨by linarith [hx₀eq, hδ2, I.hab], by linarith [hx₀eq, hδpos]⟩ :
            x₀ - δ ∈ Ioo I.a I.b))
          (hOsub hx₀) ⟨ht.1, ht.2⟩)
        (by rw [abs_of_nonpos (sub_nonpos.2 ht.2)]; linarith [ht.1, hδ1])
      have hmem : x₀ - δ ∈ C := ⟨hsub ⟨le_rfl, by linarith⟩, by
        rw [min_eq_right (by linarith), max_eq_left (by linarith)]; exact hsub⟩
      exact (csInf_le hCbb hmem).trans_lt (lt_of_lt_of_le (by linarith) (le_csSup hCba hx₀C))
  have hIooC : Ioo u v ⊆ C := fun z ⟨huz, hzv⟩ ↦ by
    obtain ⟨x, hxC, hxz⟩ := exists_lt_of_csInf_lt hCne huz
    obtain ⟨y, hyC, hzy⟩ := exists_lt_of_lt_csSup hCne hzv
    exact (intervalComp_ordConnected x₀).out hxC hyC ⟨hxz.le, hzy.le⟩
  have hCIcc_uv : C ⊆ Icc u v := fun t ht ↦ ⟨csInf_le hCbb ht, le_csSup hCba ht⟩
  have hu_iff : u ∈ C ↔ u = I.a ∧ I.a ∈ O := by
    refine ⟨fun huC ↦ ?_, fun ⟨heq, haO⟩ ↦ ?_⟩
    · by_contra hnot
      have hau' : I.a < u := lt_of_le_of_ne hau fun h ↦ hnot ⟨h.symm, h ▸ huC.1⟩
      obtain ⟨ε, hεpos, hε⟩ := hopen_ball u huC.1
      let δ := min (ε / 2) ((u - I.a) / 2)
      have hδpos : 0 < δ := lt_min (half_pos hεpos) (half_pos (sub_pos.2 hau'))
      have hδ1 : δ ≤ ε / 2 := min_le_left _ _
      have hδ2 : δ ≤ (u - I.a) / 2 := min_le_right _ _
      have hsub : Icc (u - δ) u ⊆ O := fun t ht ↦ hε t
        (I.Ioo_subset ⟨by linarith [ht.1], lt_of_le_of_lt ht.2 (huv.trans_le hvb)⟩)
        (by rw [abs_of_nonpos (sub_nonpos.2 ht.2)]; linarith [ht.1])
      have hmem : u - δ ∈ C := by
        refine ⟨hsub ⟨le_rfl, by linarith⟩, fun w hw ↦ ?_⟩
        have hux₀ : u ≤ x₀ := csInf_le hCbb hx₀C
        rw [min_eq_right (by linarith), max_eq_left (by linarith)] at hw
        rcases le_total w u with hwu | huw
        · exact hsub ⟨hw.1, hwu⟩
        · exact huC.2 ⟨by rw [min_eq_right hux₀]; exact huw, by rw [max_eq_left hux₀]; exact hw.2⟩
      linarith [csInf_le hCbb hmem]
    · rw [heq]
      refine ⟨haO, fun w hw ↦ ?_⟩
      have hax₀ : I.a ≤ x₀ := (hCIcc hx₀C).1
      rw [min_eq_right hax₀, max_eq_left hax₀] at hw
      rcases eq_or_lt_of_le hw.1 with rfl | h1
      · exact haO
      · rcases eq_or_lt_of_le hw.2 with rfl | h2
        · exact hx₀
        · exact (hIooC ⟨heq ▸ h1, lt_of_lt_of_le h2 (le_csSup hCba hx₀C)⟩).1
  have hv_iff : v ∈ C ↔ v = I.b ∧ I.b ∈ O := by
    refine ⟨fun hvC ↦ ?_, fun ⟨heq, hbO⟩ ↦ ?_⟩
    · by_contra hnot
      have hvb' : v < I.b := lt_of_le_of_ne hvb fun h ↦ hnot ⟨h, h ▸ hvC.1⟩
      obtain ⟨ε, hεpos, hε⟩ := hopen_ball v hvC.1
      let δ := min (ε / 2) ((I.b - v) / 2)
      have hδpos : 0 < δ := lt_min (half_pos hεpos) (half_pos (sub_pos.2 hvb'))
      have hδ1 : δ ≤ ε / 2 := min_le_left _ _
      have hδ2 : δ ≤ (I.b - v) / 2 := min_le_right _ _
      have hsub : Icc v (v + δ) ⊆ O := fun t ht ↦ hε t
        (I.Ioo_subset (⟨lt_of_lt_of_le (hau.trans_lt huv) ht.1, by linarith [ht.2, hδ2]⟩ :
          t ∈ Ioo I.a I.b))
        (by rw [abs_of_nonneg (sub_nonneg.2 ht.1)]; linarith [ht.2, hδ1])
      have hmem : v + δ ∈ C := by
        refine ⟨hsub ⟨by linarith, le_rfl⟩, fun w hw ↦ ?_⟩
        have hx₀v : x₀ ≤ v := le_csSup hCba hx₀C
        rw [min_eq_left (by linarith), max_eq_right (by linarith)] at hw
        rcases le_total w v with hwv | hvw
        · exact hvC.2 ⟨by rw [min_eq_left hx₀v]; exact hw.1, by rw [max_eq_right hx₀v]; exact hwv⟩
        · exact hsub ⟨hvw, hw.2⟩
      linarith [le_csSup hCba hmem]
    · rw [heq]
      refine ⟨hbO, fun w hw ↦ ?_⟩
      have hx₀b : x₀ ≤ I.b := (hCIcc hx₀C).2
      rw [min_eq_left hx₀b, max_eq_right hx₀b] at hw
      rcases eq_or_lt_of_le hw.1 with rfl | h1
      · exact hx₀
      · rcases eq_or_lt_of_le hw.2 with rfl | h2
        · exact hbO
        · exact (hIooC ⟨lt_of_le_of_lt (csInf_le hCbb hx₀C) h1, heq ▸ h2⟩).1
  exact ⟨hau, huv, hvb, hIooC, hCIcc_uv, hx₀C, hu_iff, hv_iff⟩

end IntervalHelpers

/-! ### Hausdorff endpoint lemma for overlapping interval charts -/

section HausdorffEndpoint

/-- Right-endpoint half of the Hausdorff endpoint lemma. -/
private lemma hausdorff_endpoint_right {X : Type u} [TopologicalSpace X] [T2Space X]
    {W U : Set X} {I K : IntervalSpec} (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set)
    {u v p q : ℝ} (huv : u < v) (hpq : p < q)
    (hIuv : Ioo u v ⊆ I.set) (hKpq : Ioo p q ⊆ K.set)
    (hmap : ∀ t (ht : t ∈ Ioo u v), (φ.symm ⟨t, hIuv ht⟩).val ∈ U)
    (hval : ∀ t (ht : t ∈ Ioo u v),
      (ψ ⟨(φ.symm ⟨t, hIuv ht⟩).val, hmap t ht⟩).val ∈ Ioo p q)
    (hmono : StrictMonoOn
      (fun t ↦ if ht : t ∈ Ioo u v then (ψ ⟨(φ.symm ⟨t, hIuv ht⟩).val, hmap t ht⟩).val else 0)
      (Ioo u v))
    (hsurj : ∀ s ∈ Ioo p q, ∃ t, ∃ ht : t ∈ Ioo u v,
      (ψ ⟨(φ.symm ⟨t, hIuv ht⟩).val, hmap t ht⟩).val = s)
    (hCmaxR : ∀ hv : v ∈ I.set, (φ.symm ⟨v, hv⟩).val ∈ U → v = I.b)
    (hDmaxR : ∀ hq : q ∈ K.set, (ψ.symm ⟨q, hq⟩).val ∈ W → q = K.b) :
    (v = I.b ∨ q = K.b) ∧
      (∀ hv : v ∈ I.set, ∀ hq : q ∈ K.set,
        v = I.b ∧ q = K.b ∧ (φ.symm ⟨v, hv⟩).val = (ψ.symm ⟨q, hq⟩).val) := by
  let f : ℝ → ℝ := fun t ↦
    if ht : t ∈ Ioo u v then (ψ ⟨(φ.symm ⟨t, hIuv ht⟩).val, hmap t ht⟩).val else 0
  have hRight : ∀ hv : v ∈ I.set, ∀ hq : q ∈ K.set,
      v = I.b ∧ q = K.b ∧ (φ.symm ⟨v, hv⟩).val = (ψ.symm ⟨q, hq⟩).val := by
    intro hvI hqK
    let seq : ℕ → ℝ := fun n ↦ v - (v - u) / (n + 2 : ℝ)
    have hseq_mem : ∀ n, seq n ∈ Ioo u v := fun n ↦ by
      have hpos : (0 : ℝ) < n + 2 := by positivity
      have h1 : (v - u) / (n + 2 : ℝ) < v - u :=
        (div_lt_iff₀ hpos).2 (by nlinarith [sub_pos.2 huv])
      have h2 : 0 < (v - u) / (n + 2 : ℝ) := div_pos (sub_pos.2 huv) hpos
      exact ⟨by linarith, by linarith⟩
    have hseq_mono : StrictMono seq := fun a b hab ↦ by
      have h1 : (0 : ℝ) < a + 2 := by positivity
      have h2 : (a : ℝ) + 2 < (b : ℝ) + 2 := by exact_mod_cast Nat.add_lt_add_right hab 2
      have hdiv : (v - u) / ((b : ℝ) + 2) < (v - u) / ((a : ℝ) + 2) :=
        div_lt_div_of_pos_left (sub_pos.2 huv) h1 h2
      dsimp only [seq]; linarith
    have hseq_tend : Tendsto seq atTop (𝓝 v) := by
      have h0 : Tendsto (fun n : ℕ ↦ (v - u) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
        tendsto_const_nhds.div_atTop
          (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
      simpa using tendsto_const_nhds.sub h0
    have hf_mono : Monotone (fun n ↦ f (seq n)) := fun a b hab ↦ by
      rcases eq_or_lt_of_le hab with rfl | hlt
      · exact le_rfl
      · exact (hmono (hseq_mem a) (hseq_mem b) (hseq_mono hlt)).le
    have hbdd : BddAbove (range (fun n ↦ f (seq n))) := ⟨q, by
      rintro _ ⟨n, rfl⟩
      simp only [f, dite_eq_left (hseq_mem n)]
      exact (hval (seq n) (hseq_mem n)).2.le⟩
    have hf_sup : iSup (fun n ↦ f (seq n)) = q := by
      refine le_antisymm (ciSup_le fun n ↦ by
        simp only [f, dite_eq_left (hseq_mem n)]
        exact (hval (seq n) (hseq_mem n)).2.le) ?_
      by_contra hlt
      push Not at hlt
      let m := (max p (iSup (fun n ↦ f (seq n))) + q) / 2
      have hmax_lt : max p (iSup (fun n ↦ f (seq n))) < q := max_lt hpq hlt
      have hm_mem : m ∈ Ioo p q := by
        dsimp only [m]
        exact ⟨by linarith [le_max_left p (iSup (fun n ↦ f (seq n))), hmax_lt], by linarith⟩
      obtain ⟨t, ht, hft⟩ := hsurj m hm_mem
      have hev : ∀ᶠ n in atTop, t < seq n := hseq_tend (Ioi_mem_nhds ht.2)
      obtain ⟨n, hn⟩ := hev.exists
      have h1 : f t < f (seq n) := hmono ht (hseq_mem n) hn
      have h2 : f (seq n) ≤ iSup (fun k ↦ f (seq k)) := le_ciSup hbdd n
      have h3 : f t = m := by simp only [f, dite_eq_left ht, hft]
      dsimp only [m] at h3
      linarith [le_max_right p (iSup (fun n ↦ f (seq n))), hmax_lt]
    have hf_tend : Tendsto (fun n ↦ f (seq n)) atTop (𝓝 q) :=
      hf_sup ▸ tendsto_atTop_ciSup hf_mono hbdd
    let x_seq : ℕ → X := fun n ↦ (φ.symm ⟨seq n, hIuv (hseq_mem n)⟩).val
    have hx_tend_W : Tendsto x_seq atTop (𝓝 (φ.symm ⟨v, hvI⟩).val) := by
      have hsub : Tendsto (fun n ↦ (⟨seq n, hIuv (hseq_mem n)⟩ : I.set)) atTop (𝓝 ⟨v, hvI⟩) :=
        tendsto_subtype_rng.2 hseq_tend
      exact (continuous_subtypeVal.comp φ.symm.continuous).continuousAt.tendsto.comp hsub
    have hf_mem : ∀ n, f (seq n) ∈ K.set := fun n ↦ hKpq (by
      simp only [f, dite_eq_left (hseq_mem n)]; exact hval (seq n) (hseq_mem n))
    have hx_eq_U : ∀ n, x_seq n = (ψ.symm ⟨f (seq n), hf_mem n⟩).val := fun n ↦ by
      have h1 : (⟨f (seq n), hf_mem n⟩ : K.set) = ψ ⟨x_seq n, hmap (seq n) (hseq_mem n)⟩ := by
        apply Subtype.ext
        dsimp only [f, x_seq]
        rw [dite_eq_left (hseq_mem n)]
      rw [h1, ψ.symm_apply_apply]
    have hx_tend_U : Tendsto x_seq atTop (𝓝 (ψ.symm ⟨q, hqK⟩).val) := by
      have hsub : Tendsto (fun n ↦ (⟨f (seq n), hf_mem n⟩ : K.set)) atTop (𝓝 ⟨q, hqK⟩) :=
        tendsto_subtype_rng.2 hf_tend
      have h2 := (continuous_subtypeVal.comp ψ.symm.continuous).continuousAt.tendsto.comp hsub
      exact h2.congr fun n ↦ (hx_eq_U n).symm
    have hpt_eq : (φ.symm ⟨v, hvI⟩).val = (ψ.symm ⟨q, hqK⟩).val :=
      tendsto_nhds_unique hx_tend_W hx_tend_U
    have hvU : (φ.symm ⟨v, hvI⟩).val ∈ U := hpt_eq ▸ (ψ.symm ⟨q, hqK⟩).property
    have hqW : (ψ.symm ⟨q, hqK⟩).val ∈ W := hpt_eq ▸ (φ.symm ⟨v, hvI⟩).property
    exact ⟨hCmaxR hvI hvU, hDmaxR hqK hqW, hpt_eq⟩
  refine ⟨?_, hRight⟩
  by_cases hv : v = I.b
  · exact Or.inl hv
  · by_cases hq : q = K.b
    · exact Or.inr hq
    · exfalso
      have hvI : v ∈ I.set := by
        have hmid : (u + v) / 2 ∈ Ioo u v := ⟨by linarith, by linarith⟩
        have h1 : I.a < v := by linarith [(I.subset_Icc (hIuv hmid)).1]
        have h2 : v ≤ I.b := by
          have hle : ∀ n : ℕ, v - (v - u) / (n + 2 : ℝ) ≤ I.b := fun n ↦ by
            have hpos : (0 : ℝ) < n + 2 := by positivity
            have hlt : (v - u) / (n + 2 : ℝ) < v - u :=
              (div_lt_iff₀ hpos).2 (by nlinarith [sub_pos.2 huv])
            have hmem : v - (v - u) / (n + 2 : ℝ) ∈ Ioo u v :=
              ⟨by linarith, by linarith [div_pos (sub_pos.2 huv) hpos]⟩
            exact (I.subset_Icc (hIuv hmem)).2
          have h0 : Tendsto (fun n : ℕ ↦ (v - u) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
            tendsto_const_nhds.div_atTop
              (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
          have htend : Tendsto (fun n : ℕ ↦ v - (v - u) / ((n : ℝ) + 2)) atTop (𝓝 v) := by
            simpa using tendsto_const_nhds.sub h0
          exact le_of_tendsto htend (Eventually.of_forall hle)
        exact I.Ioo_subset ⟨h1, lt_of_le_of_ne h2 hv⟩
      have hqK : q ∈ K.set := by
        have hmid : (p + q) / 2 ∈ Ioo p q := ⟨by linarith, by linarith⟩
        have h1 : K.a < q := by linarith [(K.subset_Icc (hKpq hmid)).1]
        have h2 : q ≤ K.b := by
          have hle : ∀ n : ℕ, q - (q - p) / (n + 2 : ℝ) ≤ K.b := fun n ↦ by
            have hpos : (0 : ℝ) < n + 2 := by positivity
            have hlt : (q - p) / (n + 2 : ℝ) < q - p :=
              (div_lt_iff₀ hpos).2 (by nlinarith [sub_pos.2 hpq])
            have hmem : q - (q - p) / (n + 2 : ℝ) ∈ Ioo p q :=
              ⟨by linarith, by linarith [div_pos (sub_pos.2 hpq) hpos]⟩
            exact (K.subset_Icc (hKpq hmem)).2
          have h0 : Tendsto (fun n : ℕ ↦ (q - p) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
            tendsto_const_nhds.div_atTop
              (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
          have htend : Tendsto (fun n : ℕ ↦ q - (q - p) / ((n : ℝ) + 2)) atTop (𝓝 q) := by
            simpa using tendsto_const_nhds.sub h0
          exact le_of_tendsto htend (Eventually.of_forall hle)
        exact K.Ioo_subset ⟨h1, lt_of_le_of_ne h2 hq⟩
      exact hv (hRight hvI hqK).1

/-- Left-endpoint half of the Hausdorff endpoint lemma (obtained by reflecting both charts). -/
private lemma hausdorff_endpoint_left {X : Type u} [TopologicalSpace X] [T2Space X]
    {W U : Set X} {I K : IntervalSpec} (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set)
    {u v p q : ℝ} (huv : u < v) (hpq : p < q)
    (hIuv : Ioo u v ⊆ I.set) (hKpq : Ioo p q ⊆ K.set)
    (hmap : ∀ t (ht : t ∈ Ioo u v), (φ.symm ⟨t, hIuv ht⟩).val ∈ U)
    (hval : ∀ t (ht : t ∈ Ioo u v),
      (ψ ⟨(φ.symm ⟨t, hIuv ht⟩).val, hmap t ht⟩).val ∈ Ioo p q)
    (hmono : StrictMonoOn
      (fun t ↦ if ht : t ∈ Ioo u v then (ψ ⟨(φ.symm ⟨t, hIuv ht⟩).val, hmap t ht⟩).val else 0)
      (Ioo u v))
    (hsurj : ∀ s ∈ Ioo p q, ∃ t, ∃ ht : t ∈ Ioo u v,
      (ψ ⟨(φ.symm ⟨t, hIuv ht⟩).val, hmap t ht⟩).val = s)
    (hCmaxL : ∀ hu : u ∈ I.set, (φ.symm ⟨u, hu⟩).val ∈ U → u = I.a)
    (hDmaxL : ∀ hp : p ∈ K.set, (ψ.symm ⟨p, hp⟩).val ∈ W → p = K.a) :
    (u = I.a ∨ p = K.a) ∧
      (∀ hu : u ∈ I.set, ∀ hp : p ∈ K.set,
        u = I.a ∧ p = K.a ∧ (φ.symm ⟨u, hu⟩).val = (ψ.symm ⟨p, hp⟩).val) := by
  let φ' : W ≃ₜ I.neg.set := φ.trans I.negHomeo
  let ψ' : U ≃ₜ K.neg.set := ψ.trans K.negHomeo
  have hIuv' : Ioo (-v) (-u) ⊆ I.neg.set := fun t ht ↦
    (I.negHomeo ⟨-t, hIuv ⟨by linarith [ht.2], by linarith [ht.1]⟩⟩).property |> fun h ↦ by
      simpa [IntervalSpec.negHomeo] using h
  have hKpq' : Ioo (-q) (-p) ⊆ K.neg.set := fun s hs ↦
    (K.negHomeo ⟨-s, hKpq ⟨by linarith [hs.2], by linarith [hs.1]⟩⟩).property |> fun h ↦ by
      simpa [IntervalSpec.negHomeo] using h
  have hmap' : ∀ t (ht : t ∈ Ioo (-v) (-u)), (φ'.symm ⟨t, hIuv' ht⟩).val ∈ U := fun t ht ↦ by
    have ht' : -t ∈ Ioo u v := ⟨by linarith [ht.2], by linarith [ht.1]⟩
    simpa [φ', IntervalSpec.negHomeo] using hmap (-t) ht'
  have hval' : ∀ t (ht : t ∈ Ioo (-v) (-u)),
      (ψ' ⟨(φ'.symm ⟨t, hIuv' ht⟩).val, hmap' t ht⟩).val ∈ Ioo (-q) (-p) := fun t ht ↦ by
    have ht' : -t ∈ Ioo u v := ⟨by linarith [ht.2], by linarith [ht.1]⟩
    have hv := hval (-t) ht'
    have heq : (ψ' ⟨(φ'.symm ⟨t, hIuv' ht⟩).val, hmap' t ht⟩).val =
        -(ψ ⟨(φ.symm ⟨-t, hIuv ht'⟩).val, hmap (-t) ht'⟩).val := rfl
    rw [heq]
    exact ⟨by linarith [hv.2], by linarith [hv.1]⟩
  have hmono' : StrictMonoOn
      (fun t ↦ if ht : t ∈ Ioo (-v) (-u) then
        (ψ' ⟨(φ'.symm ⟨t, hIuv' ht⟩).val, hmap' t ht⟩).val else 0)
      (Ioo (-v) (-u)) := fun t₁ ht₁ t₂ ht₂ hlt ↦ by
    have ht₁' : -t₁ ∈ Ioo u v := ⟨by linarith [ht₁.2], by linarith [ht₁.1]⟩
    have ht₂' : -t₂ ∈ Ioo u v := ⟨by linarith [ht₂.2], by linarith [ht₂.1]⟩
    simp only [dite_eq_left ht₁, dite_eq_left ht₂]
    have hm := hmono ht₂' ht₁' (by linarith)
    simp only [dite_eq_left ht₁', dite_eq_left ht₂'] at hm
    change -(ψ ⟨(φ.symm ⟨-t₁, hIuv ht₁'⟩).val, hmap (-t₁) ht₁'⟩).val <
      -(ψ ⟨(φ.symm ⟨-t₂, hIuv ht₂'⟩).val, hmap (-t₂) ht₂'⟩).val
    linarith
  have hsurj' : ∀ s ∈ Ioo (-q) (-p), ∃ t, ∃ ht : t ∈ Ioo (-v) (-u),
      (ψ' ⟨(φ'.symm ⟨t, hIuv' ht⟩).val, hmap' t ht⟩).val = s := fun s hs ↦ by
    obtain ⟨t, ht, hft⟩ := hsurj (-s) ⟨by linarith [hs.2], by linarith [hs.1]⟩
    refine ⟨-t, ⟨by linarith [ht.2], by linarith [ht.1]⟩, ?_⟩
    change -(ψ ⟨(φ.symm ⟨-(-t), _⟩).val, _⟩).val = s
    have hneg : -(-t) = t := neg_neg t
    have : (ψ ⟨(φ.symm ⟨-(-t), hIuv ⟨by linarith [ht.1], by linarith [ht.2]⟩⟩).val,
        hmap (-(-t)) ⟨by linarith [ht.1], by linarith [ht.2]⟩⟩).val = -s := by
      simpa [hneg] using hft
    linarith
  have hres := hausdorff_endpoint_right φ' ψ' (neg_lt_neg huv) (neg_lt_neg hpq) hIuv' hKpq'
    hmap' hval' hmono' hsurj'
    (fun hu' huU' ↦ by
      have huI : u ∈ I.set := by
        simpa [IntervalSpec.negHomeo] using (I.negHomeo.symm ⟨-u, hu'⟩).property
      have h1 : u = I.a := hCmaxL huI (by simpa [φ', IntervalSpec.negHomeo] using huU')
      simp [IntervalSpec.neg, h1])
    (fun hp' hpW' ↦ by
      have hpK : p ∈ K.set := by
        simpa [IntervalSpec.negHomeo] using (K.negHomeo.symm ⟨-p, hp'⟩).property
      have h1 : p = K.a := hDmaxL hpK (by simpa [ψ', IntervalSpec.negHomeo] using hpW')
      simp [IntervalSpec.neg, h1])
  refine ⟨?_, fun huI hpK ↦ ?_⟩
  · rcases hres.1 with h | h
    · exact Or.inl (by linarith [show -u = -I.a from h])
    · exact Or.inr (by linarith [show -p = -K.a from h])
  · have hu' : -u ∈ I.neg.set := (I.negHomeo ⟨u, huI⟩).property
    have hp' : -p ∈ K.neg.set := (K.negHomeo ⟨p, hpK⟩).property
    obtain ⟨h1, h2, h3⟩ := hres.2 hu' hp'
    refine ⟨by linarith [show -u = -I.a from h1], by linarith [show -p = -K.a from h2], ?_⟩
    simpa [φ', ψ', IntervalSpec.negHomeo] using h3

end HausdorffEndpoint

/-! ### Overlap component analysis -/

section OverlapComponent

/-- Coordinate overlap set in `I.set` corresponding to `W ∩ U`. -/
private def overlapSet {X : Type u} [TopologicalSpace X] {W : Set X} {I : IntervalSpec}
    (φ : W ≃ₜ I.set) (U : Set X) : Set ℝ :=
  {t : ℝ | ∃ h : t ∈ I.set, (φ.symm ⟨t, h⟩).val ∈ U}

private lemma overlapSet_subset {X : Type u} [TopologicalSpace X] {W : Set X} {I : IntervalSpec}
    (φ : W ≃ₜ I.set) (U : Set X) : overlapSet φ U ⊆ I.set := fun _ h ↦ h.1

private lemma isOpen_overlapSet {X : Type u} [TopologicalSpace X] {W U : Set X} {I : IntervalSpec}
    (hUo : IsOpen U) (φ : W ≃ₜ I.set) :
    IsOpen (Subtype.val ⁻¹' overlapSet φ U : Set I.set) := by
  have heq : (Subtype.val ⁻¹' overlapSet φ U : Set I.set) =
      (Subtype.val ∘ φ.symm) ⁻¹' U := by
    ext ⟨t, ht⟩
    exact ⟨fun ⟨_, hU⟩ ↦ hU, fun hU ↦ ⟨ht, hU⟩⟩
  rw [heq]
  exact hUo.preimage (continuous_subtypeVal.comp φ.symm.continuous)

/-- Two distinct interval-components of an open subset of `I.set` are ordered. -/
private lemma disjoint_intervalComp_order {O : Set ℝ} {t₁ t₂ : ℝ}
    (hne : intervalComp O t₁ ≠ intervalComp O t₂)
    (ht₁ : t₁ ∈ O) (ht₂ : t₂ ∈ O) :
    sSup (intervalComp O t₁) ≤ sInf (intervalComp O t₂) ∨
      sSup (intervalComp O t₂) ≤ sInf (intervalComp O t₁) := by
  have hdisj : Disjoint (intervalComp O t₁) (intervalComp O t₂) := by
    rw [Set.disjoint_left]
    intro z hz₁ hz₂
    apply hne
    rw [← intervalComp_eq_of_mem hz₁, ← intervalComp_eq_of_mem hz₂]
  have ht₁C : t₁ ∈ intervalComp O t₁ := ⟨ht₁, by simp [ht₁]⟩
  have ht₂C : t₂ ∈ intervalComp O t₂ := ⟨ht₂, by simp [ht₂]⟩
  have h12 : t₁ ≠ t₂ := fun h ↦ hne (h ▸ rfl)
  rcases lt_or_gt_of_ne h12 with hlt | hgt
  · left
    refine csSup_le ⟨t₁, ht₁C⟩ fun x hx ↦ le_csInf ⟨t₂, ht₂C⟩ fun y hy ↦ ?_
    by_contra hxy
    push Not at hxy
    rcases le_total t₁ y with hty | hyt
    · exact Set.disjoint_left.1 hdisj
        ((intervalComp_ordConnected t₁).out ht₁C hx ⟨hty, hxy.le⟩) hy
    · exact Set.disjoint_left.1 hdisj ht₁C
        ((intervalComp_ordConnected t₂).out hy ht₂C ⟨hyt, hlt.le⟩)
  · right
    refine csSup_le ⟨t₂, ht₂C⟩ fun y hy ↦ le_csInf ⟨t₁, ht₁C⟩ fun x hx ↦ ?_
    by_contra hyx
    push Not at hyx
    rcases le_total t₂ x with htx | hxt
    · exact Set.disjoint_left.1 hdisj hx
        ((intervalComp_ordConnected t₂).out ht₂C hy ⟨htx, hyx.le⟩)
    · exact Set.disjoint_left.1 hdisj
        ((intervalComp_ordConnected t₁).out hx ht₁C ⟨hxt, hgt.le⟩) ht₂C

/-- Bijection between corresponding overlap components `C ⊆ I.set` and `D ⊆ K.set`. -/
private lemma overlap_comp_bij {X : Type u} [TopologicalSpace X] {W U : Set X}
    {I K : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U) (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set)
    {t₀ : ℝ} (ht₀ : t₀ ∈ overlapSet φ U) :
    let C := intervalComp (overlapSet φ U) t₀
    let s₀ := (ψ ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩).val
    let D := intervalComp (overlapSet ψ W) s₀
    (∀ t, t ∈ C → ∃ h : t ∈ I.set, ∃ hU : (φ.symm ⟨t, h⟩).val ∈ U,
      (ψ ⟨(φ.symm ⟨t, h⟩).val, hU⟩).val ∈ D) ∧
    (∀ s, s ∈ D → ∃ h : s ∈ K.set, ∃ hW : (ψ.symm ⟨s, h⟩).val ∈ W,
      (φ ⟨(ψ.symm ⟨s, h⟩).val, hW⟩).val ∈ C) := by
  intro C s₀ D
  have hOW_sub : overlapSet φ U ⊆ I.set := overlapSet_subset φ U
  have hOU_sub : overlapSet ψ W ⊆ K.set := overlapSet_subset ψ W
  have hC_sub : C ⊆ overlapSet φ U := fun _ h ↦ h.1
  have hD_sub : D ⊆ overlapSet ψ W := fun _ h ↦ h.1
  have hdir : ∀ {A B : Set X} {J L : IntervalSpec} (_hAo : IsOpen A) (_hBo : IsOpen B)
      (e₁ : A ≃ₜ J.set) (e₂ : B ≃ₜ L.set) {a₀ : ℝ} (ha₀ : a₀ ∈ overlapSet e₁ B),
      let C₁ := intervalComp (overlapSet e₁ B) a₀
      let b₀ := (e₂ ⟨(e₁.symm ⟨a₀, ha₀.1⟩).val, ha₀.2⟩).val
      ∀ t, t ∈ C₁ → ∃ h : t ∈ J.set, ∃ hB : (e₁.symm ⟨t, h⟩).val ∈ B,
        (e₂ ⟨(e₁.symm ⟨t, h⟩).val, hB⟩).val ∈ intervalComp (overlapSet e₂ A) b₀ := by
    intro A B J L _ _ e₁ e₂ a₀ ha₀ C₁ b₀ t ht
    have hmem := ht.1
    refine ⟨hmem.1, hmem.2, ?_⟩
    let τ : C₁ → ℝ := fun z ↦ (e₂ ⟨(e₁.symm ⟨z.val, z.property.1.1⟩).val, z.property.1.2⟩).val
    have hτ_cont : Continuous τ := by
      have h1 : Continuous (fun z : C₁ ↦ (⟨z.val, z.property.1.1⟩ : J.set)) :=
        continuous_subtypeVal.subtype_mk _
      have h2 : Continuous (fun z : C₁ ↦ (⟨(e₁.symm ⟨z.val, z.property.1.1⟩).val,
          z.property.1.2⟩ : B)) :=
        (continuous_subtypeVal.comp (e₁.symm.continuous.comp h1)).subtype_mk _
      exact continuous_subtypeVal.comp (e₂.continuous.comp h2)
    have hC₁_conn : IsPreconnected (univ : Set C₁) :=
      preconnectedSpace_iff_univ.1
        (isPreconnected_iff_preconnectedSpace.1 (intervalComp_ordConnected a₀).isPreconnected)
    have hrange_conn : IsPreconnected (range τ) := by
      simpa using hC₁_conn.image τ hτ_cont.continuousOn
    have hrange_sub : range τ ⊆ overlapSet e₂ A := by
      rintro _ ⟨z, rfl⟩
      refine ⟨(e₂ _).property, ?_⟩
      have hsub : e₂.symm ⟨τ z, (e₂ _).property⟩ =
          ⟨(e₁.symm ⟨z.val, z.property.1.1⟩).val, z.property.1.2⟩ := e₂.symm_apply_apply _
      rw [hsub]
      exact (e₁.symm ⟨z.val, z.property.1.1⟩).property
    have hb₀_mem : b₀ ∈ range τ := ⟨⟨a₀, ⟨ha₀, by simp [ha₀]⟩⟩, rfl⟩
    have hτt_mem : τ ⟨t, ht⟩ ∈ range τ := ⟨⟨t, ht⟩, rfl⟩
    refine ⟨hrange_sub hτt_mem, ?_⟩
    rcases le_total b₀ (τ ⟨t, ht⟩) with hle | hle
    · rw [min_eq_left hle, max_eq_right hle]
      exact (hrange_conn.ordConnected.out hb₀_mem hτt_mem).trans hrange_sub
    · rw [min_eq_right hle, max_eq_left hle]
      exact (hrange_conn.ordConnected.out hτt_mem hb₀_mem).trans hrange_sub
  refine ⟨hdir hWo hUo φ ψ ht₀, ?_⟩
  have hs₀ : s₀ ∈ overlapSet ψ W := by
    refine ⟨(ψ _).property, ?_⟩
    have hsub : ψ.symm ⟨s₀, (ψ _).property⟩ = ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩ :=
      ψ.symm_apply_apply _
    rw [hsub]
    exact (φ.symm ⟨t₀, ht₀.1⟩).property
  have hback := hdir hUo hWo ψ φ hs₀
  have hC_eq : intervalComp (overlapSet φ U)
      (φ ⟨(ψ.symm ⟨s₀, hs₀.1⟩).val, hs₀.2⟩).val = C := by
    have heq : (φ ⟨(ψ.symm ⟨s₀, hs₀.1⟩).val, hs₀.2⟩).val = t₀ := by
      have h1 : (ψ.symm ⟨s₀, hs₀.1⟩).val = (φ.symm ⟨t₀, ht₀.1⟩).val := by
        have h2 : (⟨s₀, hs₀.1⟩ : K.set) = ψ ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩ := rfl
        rw [h2, ψ.symm_apply_apply]
      have h3 : (⟨(ψ.symm ⟨s₀, hs₀.1⟩).val, hs₀.2⟩ : W) = φ.symm ⟨t₀, ht₀.1⟩ := Subtype.ext h1
      rw [h3, φ.apply_symm_apply]
    rw [heq]
  simpa [hC_eq] using hback

/-- If an endpoint of an interval component `intervalComp O t₀` belongs to `O`, then it equals the
corresponding endpoint of `I`. -/
private lemma intervalComp_end_max (I : IntervalSpec) {O : Set ℝ} (hOsub : O ⊆ I.set)
    (hOopen : IsOpen (Subtype.val ⁻¹' O : Set I.set)) {t₀ : ℝ} (ht₀ : t₀ ∈ O) :
    (sInf (intervalComp O t₀) ∈ O → sInf (intervalComp O t₀) = I.a) ∧
    (sSup (intervalComp O t₀) ∈ O → sSup (intervalComp O t₀) = I.b) := by
  have hb := intervalComp_bounds I hOsub hOopen ht₀
  refine ⟨fun huO ↦ (hb.2.2.2.2.2.2.1.1 ⟨huO, fun w hw ↦ ?_⟩).1,
    fun hvO ↦ (hb.2.2.2.2.2.2.2.1 ⟨hvO, fun w hw ↦ ?_⟩).1⟩
  · rw [min_eq_right (hb.2.2.2.2.1 hb.2.2.2.2.2.1).1,
      max_eq_left (hb.2.2.2.2.1 hb.2.2.2.2.2.1).1] at hw
    rcases eq_or_lt_of_le hw.1 with h1 | h1
    · exact h1 ▸ huO
    · rcases eq_or_lt_of_le hw.2 with h2 | h2
      · exact h2.symm ▸ ht₀
      · exact (hb.2.2.2.1 ⟨h1, lt_of_lt_of_le h2 (hb.2.2.2.2.1 hb.2.2.2.2.2.1).2⟩).1
  · rw [min_eq_left (hb.2.2.2.2.1 hb.2.2.2.2.2.1).2,
      max_eq_right (hb.2.2.2.2.1 hb.2.2.2.2.2.1).2] at hw
    rcases eq_or_lt_of_le hw.2 with h2 | h2
    · exact h2.symm ▸ hvO
    · rcases eq_or_lt_of_le hw.1 with h1 | h1
      · exact h1 ▸ ht₀
      · exact (hb.2.2.2.1 ⟨lt_of_le_of_lt (hb.2.2.2.2.1 hb.2.2.2.2.2.1).1 h1, h2⟩).1

/-- If the transition map is strictly increasing on `Ioo u v`, it is strictly increasing on all of
`C`, maps `Ioo u v` onto `Ioo p q`, and satisfies the Hausdorff endpoint conditions. -/
private lemma overlap_comp_mono_endpoints {X : Type u} [TopologicalSpace X] [T2Space X]
    {W U : Set X} {I K : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U)
    (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set) {t₀ : ℝ} (ht₀ : t₀ ∈ overlapSet φ U)
    (hmonoIoo : StrictMonoOn
      (fun t ↦ if ht : t ∈ Ioo (sInf (intervalComp (overlapSet φ U) t₀))
          (sSup (intervalComp (overlapSet φ U) t₀)) then
        (ψ ⟨(φ.symm ⟨t, (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
          ht₀).2.2.2.1 ht |>.1.1⟩).val,
          (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
          ht₀).2.2.2.1 ht |>.1.2⟩).val else 0)
      (Ioo (sInf (intervalComp (overlapSet φ U) t₀))
        (sSup (intervalComp (overlapSet φ U) t₀)))) :
    let C := intervalComp (overlapSet φ U) t₀
    let u := sInf C
    let v := sSup C
    let s₀ := (ψ ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩).val
    let D := intervalComp (overlapSet ψ W) s₀
    let p := sInf D
    let q := sSup D
    (∀ t₁ t₂ (ht₁ : t₁ ∈ C) (ht₂ : t₂ ∈ C), t₁ < t₂ →
      (ψ ⟨(φ.symm ⟨t₁, ht₁.1.1⟩).val, ht₁.1.2⟩).val <
      (ψ ⟨(φ.symm ⟨t₂, ht₂.1.1⟩).val, ht₂.1.2⟩).val) ∧
    (u = I.a ∨ p = K.a) ∧
    (∀ hu : u ∈ I.set, ∀ hp : p ∈ K.set,
      u = I.a ∧ p = K.a ∧ (φ.symm ⟨u, hu⟩).val = (ψ.symm ⟨p, hp⟩).val) ∧
    (v = I.b ∨ q = K.b) ∧
    (∀ hv : v ∈ I.set, ∀ hq : q ∈ K.set,
      v = I.b ∧ q = K.b ∧ (φ.symm ⟨v, hv⟩).val = (ψ.symm ⟨q, hq⟩).val) := by
  intro C u v s₀ D p q
  have hbC := intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht₀
  have hs₀ : s₀ ∈ overlapSet ψ W := by
    refine ⟨(ψ _).property, ?_⟩
    have hsub : ψ.symm ⟨s₀, (ψ _).property⟩ = ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩ :=
      ψ.symm_apply_apply _
    rw [hsub]
    exact (φ.symm ⟨t₀, ht₀.1⟩).property
  have hbD := intervalComp_bounds K (overlapSet_subset ψ W) (isOpen_overlapSet hWo ψ) hs₀
  have hbij := overlap_comp_bij hWo hUo φ ψ ht₀
  have hCsub : C ⊆ I.set := fun _ h ↦ h.1.1
  have hDsub : D ⊆ K.set := fun _ h ↦ h.1.1
  have hIuv : Ioo u v ⊆ I.set := hbC.2.2.2.1.trans hCsub
  have hKpq : Ioo p q ⊆ K.set := hbD.2.2.2.1.trans hDsub
  let τ : ∀ t, t ∈ C → ℝ := fun t ht ↦ (ψ ⟨(φ.symm ⟨t, ht.1.1⟩).val, ht.1.2⟩).val
  have hτ_mem : ∀ t (ht : t ∈ C), τ t ht ∈ D := fun t ht ↦ (hbij.1 t ht).2.2
  have hτ_inj : ∀ t₁ t₂ (ht₁ : t₁ ∈ C) (ht₂ : t₂ ∈ C), τ t₁ ht₁ = τ t₂ ht₂ → t₁ = t₂ := by
    intro t₁ t₂ ht₁ ht₂ heq
    have h1 : ψ ⟨(φ.symm ⟨t₁, ht₁.1.1⟩).val, ht₁.1.2⟩ =
        ψ ⟨(φ.symm ⟨t₂, ht₂.1.1⟩).val, ht₂.1.2⟩ := Subtype.ext heq
    have h2 : (φ.symm ⟨t₁, ht₁.1.1⟩).val = (φ.symm ⟨t₂, ht₂.1.1⟩).val :=
      congrArg (Subtype.val : U → X) (ψ.injective h1)
    exact congrArg Subtype.val (φ.symm.injective (Subtype.ext h2))
  have hτ_surj : ∀ s ∈ D, ∃ t, ∃ ht : t ∈ C, τ t ht = s := by
    intro s hs
    obtain ⟨hsK, hsW, htC⟩ := hbij.2 s hs
    refine ⟨_, htC, ?_⟩
    have h1 : (φ.symm ⟨(φ ⟨(ψ.symm ⟨s, hsK⟩).val, hsW⟩).val, htC.1.1⟩).val =
        (ψ.symm ⟨s, hsK⟩).val := by
      have : (⟨(φ ⟨(ψ.symm ⟨s, hsK⟩).val, hsW⟩).val, htC.1.1⟩ : I.set) =
          φ ⟨(ψ.symm ⟨s, hsK⟩).val, hsW⟩ := rfl
      rw [this, φ.symm_apply_apply]
    have h2 : (⟨(φ.symm ⟨(φ ⟨(ψ.symm ⟨s, hsK⟩).val, hsW⟩).val, htC.1.1⟩).val, htC.1.2⟩ : U) =
        ψ.symm ⟨s, hsK⟩ := Subtype.ext h1
    change (ψ _).val = s
    rw [h2, ψ.apply_symm_apply]
  have hτ_cont : Continuous (fun z : C ↦ τ z.val z.property) := by
    have h1 : Continuous (fun z : C ↦ (⟨z.val, z.property.1.1⟩ : I.set)) :=
      continuous_subtypeVal.subtype_mk _
    have h2 : Continuous (fun z : C ↦ (⟨(φ.symm ⟨z.val, z.property.1.1⟩).val,
        z.property.1.2⟩ : U)) :=
      (continuous_subtypeVal.comp (φ.symm.continuous.comp h1)).subtype_mk _
    exact continuous_subtypeVal.comp (ψ.continuous.comp h2)
  have hmono_Ioo' : ∀ t₁ t₂ (ht₁ : t₁ ∈ Ioo u v) (ht₂ : t₂ ∈ Ioo u v),
      t₁ < t₂ → τ t₁ (hbC.2.2.2.1 ht₁) < τ t₂ (hbC.2.2.2.1 ht₂) := by
    intro t₁ t₂ ht₁ ht₂ hlt
    have hm := hmonoIoo ht₁ ht₂ hlt
    change (if ht : t₁ ∈ Ioo u v then _ else 0) < (if ht : t₂ ∈ Ioo u v then _ else 0) at hm
    simp only [dite_eq_left ht₁, dite_eq_left ht₂] at hm
    exact hm
  have hmonoC : ∀ t₁ t₂ (ht₁ : t₁ ∈ C) (ht₂ : t₂ ∈ C), t₁ < t₂ → τ t₁ ht₁ < τ t₂ ht₂ := by
    intro t₁ t₂ ht₁ ht₂ hlt
    have h1 : u ≤ t₁ := (hbC.2.2.2.2.1 ht₁).1
    have h2 : t₂ ≤ v := (hbC.2.2.2.2.1 ht₂).2
    have hmid : (t₁ + t₂) / 2 ∈ Ioo u v := ⟨by linarith, by linarith⟩
    have hle_left : τ t₁ ht₁ ≤ τ ((t₁ + t₂) / 2) (hbC.2.2.2.1 hmid) := by
      rcases eq_or_lt_of_le h1 with rfl | ht₁_gt
      · let seq : ℕ → ℝ := fun n ↦ u + ((u + t₂) / 2 - u) / (n + 2 : ℝ)
        have hmem : ∀ n, seq n ∈ Ioo u ((u + t₂) / 2) := fun n ↦ by
          have hpos : (0 : ℝ) < n + 2 := by positivity
          have hd : 0 < ((u + t₂) / 2 - u) / (n + 2 : ℝ) := div_pos (by linarith) hpos
          have hd2 : ((u + t₂) / 2 - u) / (n + 2 : ℝ) < (u + t₂) / 2 - u :=
            (div_lt_iff₀ hpos).2 (by nlinarith)
          exact ⟨by linarith, by linarith⟩
        have htend : Tendsto (fun n ↦ (⟨seq n, hbC.2.2.2.1 ⟨(hmem n).1,
            (hmem n).2.trans hmid.2⟩⟩ : C)) atTop (𝓝 ⟨u, ht₁⟩) := by
          refine tendsto_subtype_rng.2 ?_
          have h0 : Tendsto (fun n : ℕ ↦ ((u + t₂) / 2 - u) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
            tendsto_const_nhds.div_atTop
              (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
          simpa [seq] using tendsto_const_nhds.add h0
        exact le_of_tendsto (hτ_cont.continuousAt.tendsto.comp htend)
          (Eventually.of_forall fun n ↦
            (hmono_Ioo' (seq n) ((u + t₂) / 2) ⟨(hmem n).1, (hmem n).2.trans hmid.2⟩ hmid
              (hmem n).2).le)
      · exact (hmono_Ioo' t₁ ((t₁ + t₂) / 2) ⟨ht₁_gt, by linarith⟩ hmid (by linarith)).le
    have hle_right : τ ((t₁ + t₂) / 2) (hbC.2.2.2.1 hmid) ≤ τ t₂ ht₂ := by
      rcases eq_or_lt_of_le h2 with rfl | ht₂_lt
      · let seq : ℕ → ℝ := fun n ↦ v - (v - (t₁ + v) / 2) / (n + 2 : ℝ)
        have hmem : ∀ n, seq n ∈ Ioo ((t₁ + v) / 2) v := fun n ↦ by
          have hpos : (0 : ℝ) < n + 2 := by positivity
          have hd : 0 < (v - (t₁ + v) / 2) / (n + 2 : ℝ) := div_pos (by linarith) hpos
          have hd2 : (v - (t₁ + v) / 2) / (n + 2 : ℝ) < v - (t₁ + v) / 2 :=
            (div_lt_iff₀ hpos).2 (by nlinarith)
          exact ⟨by linarith, by linarith⟩
        have htend : Tendsto (fun n ↦ (⟨seq n, hbC.2.2.2.1 ⟨hmid.1.trans (hmem n).1,
            (hmem n).2⟩⟩ : C)) atTop (𝓝 ⟨v, ht₂⟩) := by
          refine tendsto_subtype_rng.2 ?_
          have h0 : Tendsto (fun n : ℕ ↦ (v - (t₁ + v) / 2) / ((n : ℝ) + 2)) atTop (𝓝 0) :=
            tendsto_const_nhds.div_atTop
              (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
          simpa [seq] using tendsto_const_nhds.sub h0
        exact ge_of_tendsto (hτ_cont.continuousAt.tendsto.comp htend)
          (Eventually.of_forall fun n ↦
            (hmono_Ioo' ((t₁ + v) / 2) (seq n) hmid ⟨hmid.1.trans (hmem n).1, (hmem n).2⟩
              (hmem n).1).le)
      · exact (hmono_Ioo' ((t₁ + t₂) / 2) t₂ hmid ⟨by linarith, ht₂_lt⟩ (by linarith)).le
    have hne : τ t₁ ht₁ ≠ τ t₂ ht₂ := fun h ↦ hlt.ne (hτ_inj t₁ t₂ ht₁ ht₂ h)
    exact lt_of_le_of_ne (hle_left.trans hle_right) hne
  have hval : ∀ t (ht : t ∈ Ioo u v), τ t (hbC.2.2.2.1 ht) ∈ Ioo p q := fun t ht ↦ by
    have hmemD := hτ_mem t (hbC.2.2.2.1 ht)
    have hIcc := hbD.2.2.2.2.1 hmemD
    have hlt1 : (u + t) / 2 ∈ Ioo u v := ⟨by linarith [ht.1], by linarith [ht.1, ht.2]⟩
    have hlt2 : (t + v) / 2 ∈ Ioo u v := ⟨by linarith [ht.1, ht.2], by linarith [ht.2]⟩
    have h1 := hmonoC ((u + t) / 2) t (hbC.2.2.2.1 hlt1) (hbC.2.2.2.1 ht) (by linarith [ht.1])
    have h2 := hmonoC t ((t + v) / 2) (hbC.2.2.2.1 ht) (hbC.2.2.2.1 hlt2) (by linarith [ht.2])
    exact ⟨lt_of_le_of_lt (hbD.2.2.2.2.1 (hτ_mem _ (hbC.2.2.2.1 hlt1))).1 h1,
      lt_of_lt_of_le h2 (hbD.2.2.2.2.1 (hτ_mem _ (hbC.2.2.2.1 hlt2))).2⟩
  have hsurj : ∀ s ∈ Ioo p q, ∃ t, ∃ ht : t ∈ Ioo u v, τ t (hbC.2.2.2.1 ht) = s := by
    intro s hs
    obtain ⟨t, htC, hts⟩ := hτ_surj s (hbD.2.2.2.1 hs)
    have htIcc := hbC.2.2.2.2.1 htC
    have htu : u < t := by
      rcases eq_or_lt_of_le htIcc.1 with rfl | hgt
      · exfalso
        obtain ⟨t', ht'C, ht's⟩ := hτ_surj ((p + s) / 2)
          (hbD.2.2.2.1 ⟨by linarith [hs.1], by linarith [hs.1, hs.2]⟩)
        have hle : u ≤ t' := (hbC.2.2.2.2.1 ht'C).1
        rcases eq_or_lt_of_le hle with rfl | hlt'
        · linarith [hs.1, hts.symm.trans ht's]
        · linarith [hmonoC u t' htC ht'C hlt', hs.1]
      · exact hgt
    have htv : t < v := by
      rcases eq_or_lt_of_le htIcc.2 with rfl | hlt
      · exfalso
        obtain ⟨t', ht'C, ht's⟩ := hτ_surj ((s + q) / 2)
          (hbD.2.2.2.1 ⟨by linarith [hs.1, hs.2], by linarith [hs.2]⟩)
        have hle : t' ≤ v := (hbC.2.2.2.2.1 ht'C).2
        rcases eq_or_lt_of_le hle with rfl | hlt'
        · linarith [hs.2, hts.symm.trans ht's]
        · linarith [hmonoC t' v ht'C htC hlt', hs.2]
      · exact hlt
    exact ⟨t, ⟨htu, htv⟩, hts⟩
  have hCmax := intervalComp_end_max I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht₀
  have hDmax := intervalComp_end_max K (overlapSet_subset ψ W) (isOpen_overlapSet hWo ψ) hs₀
  have hLeft := hausdorff_endpoint_left φ ψ hbC.2.1 hbD.2.1 hIuv hKpq
    (fun t ht ↦ (hbC.2.2.2.1 ht).1.2) hval hmonoIoo hsurj
    (fun hu huU ↦ hCmax.1 ⟨hu, huU⟩) (fun hp hpW ↦ hDmax.1 ⟨hp, hpW⟩)
  have hRight := hausdorff_endpoint_right φ ψ hbC.2.1 hbD.2.1 hIuv hKpq
    (fun t ht ↦ (hbC.2.2.2.1 ht).1.2) hval hmonoIoo hsurj
    (fun hv hvU ↦ hCmax.2 ⟨hv, hvU⟩) (fun hq hqW ↦ hDmax.2 ⟨hq, hqW⟩)
  exact ⟨hmonoC, hLeft.1, hLeft.2, hRight.1, hRight.2⟩

/-- Antitone version of `overlap_comp_mono_endpoints` (by reflecting `K`). -/
private lemma overlap_comp_anti_endpoints {X : Type u} [TopologicalSpace X] [T2Space X]
    {W U : Set X} {I K : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U)
    (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set) {t₀ : ℝ} (ht₀ : t₀ ∈ overlapSet φ U)
    (hantiIoo : StrictAntiOn
      (fun t ↦ if ht : t ∈ Ioo (sInf (intervalComp (overlapSet φ U) t₀))
          (sSup (intervalComp (overlapSet φ U) t₀)) then
        (ψ ⟨(φ.symm ⟨t, (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
          ht₀).2.2.2.1 ht |>.1.1⟩).val,
          (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
          ht₀).2.2.2.1 ht |>.1.2⟩).val else 0)
      (Ioo (sInf (intervalComp (overlapSet φ U) t₀))
        (sSup (intervalComp (overlapSet φ U) t₀)))) :
    let C := intervalComp (overlapSet φ U) t₀
    let u := sInf C
    let v := sSup C
    let s₀ := (ψ ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩).val
    let D := intervalComp (overlapSet ψ W) s₀
    let p := sInf D
    let q := sSup D
    (∀ t₁ t₂ (ht₁ : t₁ ∈ C) (ht₂ : t₂ ∈ C), t₁ < t₂ →
      (ψ ⟨(φ.symm ⟨t₂, ht₂.1.1⟩).val, ht₂.1.2⟩).val <
      (ψ ⟨(φ.symm ⟨t₁, ht₁.1.1⟩).val, ht₁.1.2⟩).val) ∧
    (u = I.a ∨ q = K.b) ∧
    (v = I.b ∨ p = K.a) := by
  intro C u v s₀ D p q
  let ψ' : U ≃ₜ K.neg.set := ψ.trans K.negHomeo
  have hmono' : StrictMonoOn
      (fun t ↦ if ht : t ∈ Ioo u v then
        (ψ' ⟨(φ.symm ⟨t, (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
          ht₀).2.2.2.1 ht |>.1.1⟩).val,
          (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
          ht₀).2.2.2.1 ht |>.1.2⟩).val else 0)
      (Ioo u v) := fun t₁ ht₁ t₂ ht₂ hlt ↦ by
    simp only [dite_eq_left ht₁, dite_eq_left ht₂]
    have ha := hantiIoo ht₁ ht₂ hlt
    change (if ht : t₂ ∈ Ioo u v then _ else 0) < (if ht : t₁ ∈ Ioo u v then _ else 0) at ha
    simp only [dite_eq_left ht₁, dite_eq_left ht₂] at ha
    change -(ψ _).val < -(ψ _).val
    linarith
  have hres := overlap_comp_mono_endpoints hWo hUo φ ψ' ht₀ hmono'
  have hs₀'_eq : (ψ' ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩).val = -s₀ := rfl
  have hD'_eq : intervalComp (overlapSet ψ' W) (-s₀) = Neg.neg '' D := by
    have hO'_eq : overlapSet ψ' W = Neg.neg '' overlapSet ψ W := by
      ext s
      constructor
      · rintro ⟨hs, hsW⟩
        refine ⟨-s, ⟨?_, ?_⟩, neg_neg s⟩
        · simpa [IntervalSpec.negHomeo] using (K.negHomeo.symm ⟨s, hs⟩).property
        · simpa [ψ', IntervalSpec.negHomeo] using hsW
      · rintro ⟨r, ⟨hr, hrW⟩, rfl⟩
        refine ⟨(K.negHomeo ⟨r, hr⟩).property, ?_⟩
        simpa [ψ', IntervalSpec.negHomeo] using hrW
    ext s
    rw [hO'_eq]
    constructor
    · rintro ⟨⟨r, hr, rfl⟩, hseg⟩
      refine ⟨r, ⟨hr, fun w hw ↦ ?_⟩, rfl⟩
      have hnw : -w ∈ Icc (min (-s₀) (-r)) (max (-s₀) (-r)) := by
        refine ⟨?_, ?_⟩
        · rcases le_total s₀ r with h | h
          · rw [min_eq_right (neg_le_neg h)]; linarith [hw.2, max_eq_right h]
          · rw [min_eq_left (neg_le_neg h)]; linarith [hw.2, max_eq_left h]
        · rcases le_total s₀ r with h | h
          · rw [max_eq_left (neg_le_neg h)]; linarith [hw.1, min_eq_left h]
          · rw [max_eq_right (neg_le_neg h)]; linarith [hw.1, min_eq_right h]
      obtain ⟨z, hz, hzw⟩ := hseg hnw
      have : z = w := by linarith
      rwa [← this]
    · rintro ⟨r, ⟨hr, hseg⟩, rfl⟩
      refine ⟨⟨r, hr, rfl⟩, fun w hw ↦ ?_⟩
      refine ⟨-w, hseg ?_, neg_neg w⟩
      have h1 : min s₀ r ≤ -w := by
        rcases le_total s₀ r with h | h
        · rw [min_eq_left h]
          have h2 := hw.2
          rw [max_eq_left (neg_le_neg h)] at h2
          linarith
        · rw [min_eq_right h]
          have h2 := hw.2
          rw [max_eq_right (neg_le_neg h)] at h2
          linarith
      have h2 : -w ≤ max s₀ r := by
        rcases le_total s₀ r with h | h
        · rw [max_eq_right h]
          have h1' := hw.1
          rw [min_eq_right (neg_le_neg h)] at h1'
          linarith
        · rw [max_eq_left h]
          have h1' := hw.1
          rw [min_eq_left (neg_le_neg h)] at h1'
          linarith
      exact ⟨h1, h2⟩
  have hs₀_mem : s₀ ∈ overlapSet ψ W := by
    refine ⟨(ψ _).property, ?_⟩
    have hsub : ψ.symm ⟨s₀, (ψ _).property⟩ = ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩ :=
      ψ.symm_apply_apply _
    rw [hsub]
    exact (φ.symm ⟨t₀, ht₀.1⟩).property
  have hD_ne : D.Nonempty := ⟨s₀, ⟨hs₀_mem, by simp [hs₀_mem]⟩⟩
  have hD_bb : BddBelow D := ⟨K.a, fun _ h ↦ (K.subset_Icc h.1.1).1⟩
  have hD_ba : BddAbove D := ⟨K.b, fun _ h ↦ (K.subset_Icc h.1.1).2⟩
  have hnegD_bb : BddBelow (Neg.neg '' D) :=
    ⟨-K.b, by rintro _ ⟨y, hy, rfl⟩; exact neg_le_neg (K.subset_Icc hy.1.1).2⟩
  have hnegD_ba : BddAbove (Neg.neg '' D) :=
    ⟨-K.a, by rintro _ ⟨y, hy, rfl⟩; exact neg_le_neg (K.subset_Icc hy.1.1).1⟩
  have hp'_eq : sInf (intervalComp (overlapSet ψ' W) (-s₀)) = -q := by
    rw [hD'_eq]
    refine le_antisymm ?_
      (le_csInf (hD_ne.image _) (by rintro _ ⟨y, hy, rfl⟩; exact neg_le_neg (le_csSup hD_ba hy)))
    rw [le_neg]
    exact csSup_le hD_ne fun x hx ↦ by
      linarith [csInf_le hnegD_bb (⟨x, hx, rfl⟩ : -x ∈ Neg.neg '' D)]
  have hq'_eq : sSup (intervalComp (overlapSet ψ' W) (-s₀)) = -p := by
    rw [hD'_eq]
    refine le_antisymm
      (csSup_le (hD_ne.image _) (by rintro _ ⟨y, hy, rfl⟩; exact neg_le_neg (csInf_le hD_bb hy))) ?_
    rw [neg_le]
    exact le_csInf hD_ne fun x hx ↦ by
      linarith [le_csSup hnegD_ba (⟨x, hx, rfl⟩ : -x ∈ Neg.neg '' D)]
  refine ⟨fun t₁ t₂ ht₁ ht₂ hlt ↦ ?_, ?_, ?_⟩
  · have hm := hres.1 t₁ t₂ ht₁ ht₂ hlt
    change -(ψ _).val < -(ψ _).val at hm
    linarith
  · rcases hres.2.1 with h | h
    · exact Or.inl h
    · right
      have h1 : -q = -K.b := by
        rw [← hp'_eq, ← hs₀'_eq]
        exact h
      linarith
  · rcases hres.2.2.2.1 with h | h
    · exact Or.inl h
    · right
      have h1 : -p = -K.a := by
        rw [← hq'_eq, ← hs₀'_eq]
        exact h
      linarith

/-- On any overlap component, the transition map on `Ioo u v` is either strictly increasing or
strictly decreasing. -/
private lemma overlap_comp_mono_or_anti {X : Type u} [TopologicalSpace X] {W U : Set X}
    {I K : IntervalSpec} (hUo : IsOpen U) (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set)
    {t₀ : ℝ} (ht₀ : t₀ ∈ overlapSet φ U) :
    let u := sInf (intervalComp (overlapSet φ U) t₀)
    let v := sSup (intervalComp (overlapSet φ U) t₀)
    let f : ℝ → ℝ := fun t ↦ if ht : t ∈ Ioo u v then
      (ψ ⟨(φ.symm ⟨t, (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
        ht₀).2.2.2.1 ht |>.1.1⟩).val,
        (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
        ht₀).2.2.2.1 ht |>.1.2⟩).val else 0
    StrictMonoOn f (Ioo u v) ∨ StrictAntiOn f (Ioo u v) := by
  intro u v f
  have hbC := intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht₀
  refine strictMono_or_strictAnti_on_Ioo ?_ ?_
  · rw [continuousOn_iff_continuous_domRestrict]
    have h1 : Continuous (fun z : Ioo u v ↦ (⟨z.val, (hbC.2.2.2.1 z.property).1.1⟩ : I.set)) :=
      continuous_subtypeVal.subtype_mk _
    have h2 : Continuous (fun z : Ioo u v ↦ (⟨(φ.symm ⟨z.val,
        (hbC.2.2.2.1 z.property).1.1⟩).val, (hbC.2.2.2.1 z.property).1.2⟩ : U)) :=
      (continuous_subtypeVal.comp (φ.symm.continuous.comp h1)).subtype_mk _
    exact (continuous_subtypeVal.comp (ψ.continuous.comp h2)).congr fun z ↦ by
      change (ψ _).val = f z.val
      simp only [f, dite_eq_left z.property]
  · intro t₁ ht₁ t₂ ht₂ heq
    simp only [f, dite_eq_left ht₁, dite_eq_left ht₂] at heq
    have h1 : ψ ⟨(φ.symm ⟨t₁, (hbC.2.2.2.1 ht₁).1.1⟩).val, (hbC.2.2.2.1 ht₁).1.2⟩ =
        ψ ⟨(φ.symm ⟨t₂, (hbC.2.2.2.1 ht₂).1.1⟩).val, (hbC.2.2.2.1 ht₂).1.2⟩ := Subtype.ext heq
    have h2 : (φ.symm ⟨t₁, (hbC.2.2.2.1 ht₁).1.1⟩).val =
        (φ.symm ⟨t₂, (hbC.2.2.2.1 ht₂).1.1⟩).val :=
      congrArg (Subtype.val : U → X) (ψ.injective h1)
    exact congrArg Subtype.val (φ.symm.injective (Subtype.ext h2))

end OverlapComponent

/-! ### Two overlap components force `Circle` -/

section TwoComponentCircle

/-- A closed subinterval `[s₁, s₂] ⊆ I.set` inside an interval chart defines a closed arc in `X`
homeomorphic to `unitInterval`. -/
private noncomputable def arcOfChart {X : Type u} [TopologicalSpace X] {W : Set X}
    {I : IntervalSpec} (φ : W ≃ₜ I.set) {s₁ s₂ : ℝ} (hs : s₁ < s₂) (hsub : Icc s₁ s₂ ⊆ I.set) :
    let A : Set X := {x | ∃ hW : x ∈ W, (φ ⟨x, hW⟩).val ∈ Icc s₁ s₂}
    unitInterval ≃ₜ A := by
  intro A
  let d := s₂ - s₁
  have hd : 0 < d := sub_pos.2 hs
  refine
    { toFun := fun t ↦
        ⟨(φ.symm ⟨s₁ + d * t.val, hsub ⟨by nlinarith [t.property.1],
            by nlinarith [t.property.2]⟩⟩).val,
          (φ.symm _).property, by
            have h1 : (φ ⟨(φ.symm ⟨s₁ + d * t.val, hsub ⟨by nlinarith [t.property.1],
                by nlinarith [t.property.2]⟩⟩).val, (φ.symm _).property⟩).val = s₁ + d * t.val :=
              congrArg Subtype.val (φ.apply_symm_apply ⟨s₁ + d * t.val,
                hsub ⟨by nlinarith [t.property.1], by nlinarith [t.property.2]⟩⟩)
            rw [h1]
            exact ⟨by nlinarith [t.property.1], by nlinarith [t.property.2]⟩⟩
      invFun := fun x ↦
        ⟨((φ ⟨x.val, x.property.1⟩).val - s₁) / d,
          div_nonneg (sub_nonneg.2 x.property.2.1) hd.le,
          (div_le_one hd).2 (sub_le_iff_le_add'.2 (by linarith [x.property.2.2]))⟩
      left_inv := fun t ↦ by
        apply Subtype.ext
        have h1 : (φ ⟨(φ.symm ⟨s₁ + d * t.val, hsub ⟨by nlinarith [t.property.1],
            by nlinarith [t.property.2]⟩⟩).val, (φ.symm _).property⟩).val = s₁ + d * t.val :=
          congrArg Subtype.val (φ.apply_symm_apply ⟨s₁ + d * t.val,
            hsub ⟨by nlinarith [t.property.1], by nlinarith [t.property.2]⟩⟩)
        dsimp only
        rw [h1]
        field_simp [hd.ne']
        ring
      right_inv := fun x ↦ by
        apply Subtype.ext
        have h1 : s₁ + d * (((φ ⟨x.val, x.property.1⟩).val - s₁) / d) =
            (φ ⟨x.val, x.property.1⟩).val := by
          field_simp [hd.ne']
          ring
        have hlo : 0 ≤ ((φ ⟨x.val, x.property.1⟩).val - s₁) / d :=
          div_nonneg (sub_nonneg.2 x.property.2.1) hd.le
        have hhi : ((φ ⟨x.val, x.property.1⟩).val - s₁) / d ≤ 1 :=
          (div_le_one hd).2 (sub_le_iff_le_add'.2 (by linarith [x.property.2.2]))
        have h2 : (⟨s₁ + d * (((φ ⟨x.val, x.property.1⟩).val - s₁) / d),
            hsub ⟨by nlinarith, by nlinarith⟩⟩ : I.set) =
            φ ⟨x.val, x.property.1⟩ := Subtype.ext h1
        dsimp only
        rw [h2, φ.symm_apply_apply]
      continuous_toFun := by
        refine Continuous.subtype_mk ?_ _
        refine continuous_subtypeVal.comp (φ.symm.continuous.comp ?_)
        exact (continuous_const.add (continuous_const.mul continuous_subtypeVal)).subtype_mk _
      continuous_invFun := by
        refine Continuous.subtype_mk ?_ _
        have hW : Continuous (fun x : A ↦ (⟨x.val, x.property.1⟩ : W)) :=
          continuous_subtypeVal.subtype_mk _
        exact ((continuous_subtypeVal.comp (φ.continuous.comp hW)).sub
          continuous_const).div_const d }

/-- In the aligned two-component situation, both transition branches are strictly decreasing, use
opposite ends of `I` and `K`, and exhaust `overlapSet φ U`. -/
private lemma two_comp_aligned_structure {X : Type u} [TopologicalSpace X] [T2Space X]
    {W U : Set X} {I K : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U)
    (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set) {t₁ t₂ : ℝ}
    (ht₁ : t₁ ∈ overlapSet φ U) (ht₂ : t₂ ∈ overlapSet φ U)
    (hvu : sSup (intervalComp (overlapSet φ U) t₁) ≤ sInf (intervalComp (overlapSet φ U) t₂))
    (hqp : sSup (intervalComp (overlapSet ψ W) (ψ ⟨(φ.symm ⟨t₁, ht₁.1⟩).val, ht₁.2⟩).val) ≤
      sInf (intervalComp (overlapSet ψ W) (ψ ⟨(φ.symm ⟨t₂, ht₂.1⟩).val, ht₂.2⟩).val)) :
    let C₁ := intervalComp (overlapSet φ U) t₁
    let C₂ := intervalComp (overlapSet φ U) t₂
    (∀ a b (ha : a ∈ C₁) (hb : b ∈ C₁), a < b →
      (ψ ⟨(φ.symm ⟨b, hb.1.1⟩).val, hb.1.2⟩).val <
      (ψ ⟨(φ.symm ⟨a, ha.1.1⟩).val, ha.1.2⟩).val) ∧
    (∀ a b (ha : a ∈ C₂) (hb : b ∈ C₂), a < b →
      (ψ ⟨(φ.symm ⟨b, hb.1.1⟩).val, hb.1.2⟩).val <
      (ψ ⟨(φ.symm ⟨a, ha.1.1⟩).val, ha.1.2⟩).val) ∧
    (∀ t ∈ overlapSet φ U, t ∈ C₁ ∨ t ∈ C₂) := by
  intro C₁ C₂
  let u₁ := sInf C₁; let v₁ := sSup C₁
  let u₂ := sInf C₂; let v₂ := sSup C₂
  let r₀₁ := (ψ ⟨(φ.symm ⟨t₁, ht₁.1⟩).val, ht₁.2⟩).val
  let r₀₂ := (ψ ⟨(φ.symm ⟨t₂, ht₂.1⟩).val, ht₂.2⟩).val
  let D₁ := intervalComp (overlapSet ψ W) r₀₁
  let D₂ := intervalComp (overlapSet ψ W) r₀₂
  let p₁ := sInf D₁; let q₁ := sSup D₁
  let p₂ := sInf D₂; let q₂ := sSup D₂
  have hbC₁ := intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht₁
  have hbC₂ := intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht₂
  have hr₀₁ : r₀₁ ∈ overlapSet ψ W := by
    refine ⟨(ψ _).property, ?_⟩
    have hsub : ψ.symm ⟨r₀₁, (ψ _).property⟩ = ⟨(φ.symm ⟨t₁, ht₁.1⟩).val, ht₁.2⟩ :=
      ψ.symm_apply_apply _
    rw [hsub]; exact (φ.symm ⟨t₁, ht₁.1⟩).property
  have hr₀₂ : r₀₂ ∈ overlapSet ψ W := by
    refine ⟨(ψ _).property, ?_⟩
    have hsub : ψ.symm ⟨r₀₂, (ψ _).property⟩ = ⟨(φ.symm ⟨t₂, ht₂.1⟩).val, ht₂.2⟩ :=
      ψ.symm_apply_apply _
    rw [hsub]; exact (φ.symm ⟨t₂, ht₂.1⟩).property
  have hbD₁ := intervalComp_bounds K (overlapSet_subset ψ W) (isOpen_overlapSet hWo ψ) hr₀₁
  have hbD₂ := intervalComp_bounds K (overlapSet_subset ψ W) (isOpen_overlapSet hWo ψ) hr₀₂
  have hv₁_lt : v₁ < I.b := lt_of_le_of_lt hvu (lt_of_lt_of_le hbC₂.2.1 hbC₂.2.2.1)
  have hu₂_gt : I.a < u₂ := lt_of_le_of_lt hbC₁.1 (lt_of_lt_of_le hbC₁.2.1 hvu)
  have hq₁_lt : q₁ < K.b := lt_of_le_of_lt hqp (lt_of_lt_of_le hbD₂.2.1 hbD₂.2.2.1)
  have hp₂_gt : K.a < p₂ := lt_of_le_of_lt hbD₁.1 (lt_of_lt_of_le hbD₁.2.1 hqp)
  have hanti₁ : (∀ a b (ha : a ∈ C₁) (hb : b ∈ C₁), a < b →
      (ψ ⟨(φ.symm ⟨b, hb.1.1⟩).val, hb.1.2⟩).val < (ψ ⟨(φ.symm ⟨a, ha.1.1⟩).val, ha.1.2⟩).val) ∧
      u₁ = I.a ∧ p₁ = K.a := by
    rcases overlap_comp_mono_or_anti hUo φ ψ ht₁ with hmono | hanti
    · exfalso
      rcases (overlap_comp_mono_endpoints hWo hUo φ ψ ht₁ hmono).2.2.2.1 with h | h
      · exact hv₁_lt.ne h
      · exact hq₁_lt.ne h
    · have ha := overlap_comp_anti_endpoints hWo hUo φ ψ ht₁ hanti
      exact ⟨ha.1, ha.2.1.resolve_right hq₁_lt.ne, ha.2.2.resolve_left hv₁_lt.ne⟩
  have hanti₂ : (∀ a b (ha : a ∈ C₂) (hb : b ∈ C₂), a < b →
      (ψ ⟨(φ.symm ⟨b, hb.1.1⟩).val, hb.1.2⟩).val < (ψ ⟨(φ.symm ⟨a, ha.1.1⟩).val, ha.1.2⟩).val) ∧
      v₂ = I.b ∧ q₂ = K.b := by
    rcases overlap_comp_mono_or_anti hUo φ ψ ht₂ with hmono | hanti
    · exfalso
      rcases (overlap_comp_mono_endpoints hWo hUo φ ψ ht₂ hmono).2.1 with h | h
      · exact hu₂_gt.ne' h
      · exact hp₂_gt.ne' h
    · have ha := overlap_comp_anti_endpoints hWo hUo φ ψ ht₂ hanti
      exact ⟨ha.1, ha.2.2.resolve_right hp₂_gt.ne', ha.2.1.resolve_left hu₂_gt.ne'⟩
  refine ⟨hanti₁.1, hanti₂.1, ?_⟩
  intro t ht
  by_contra hnot
  push Not at hnot
  let C₃ := intervalComp (overlapSet φ U) t
  let r₃ := (ψ ⟨(φ.symm ⟨t, ht.1⟩).val, ht.2⟩).val
  let D₃ := intervalComp (overlapSet ψ W) r₃
  have hr₃ : r₃ ∈ overlapSet ψ W := by
    refine ⟨(ψ _).property, ?_⟩
    have hsub : ψ.symm ⟨r₃, (ψ _).property⟩ = ⟨(φ.symm ⟨t, ht.1⟩).val, ht.2⟩ :=
      ψ.symm_apply_apply _
    rw [hsub]; exact (φ.symm ⟨t, ht.1⟩).property
  have hbC₃ := intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht
  have hbD₃ := intervalComp_bounds K (overlapSet_subset ψ W) (isOpen_overlapSet hWo ψ) hr₃
  have hne₁ : C₃ ≠ C₁ := fun heq ↦ hnot.1 (heq ▸ hbC₃.2.2.2.2.2.1)
  have hne₂ : C₃ ≠ C₂ := fun heq ↦ hnot.2 (heq ▸ hbC₃.2.2.2.2.2.1)
  have hu₃_gt : I.a < sInf C₃ := by
    rcases disjoint_intervalComp_order hne₁ ht ht₁ with h | h
    · linarith [hbC₃.1, hbC₃.2.1, hanti₁.2.1]
    · linarith [hbC₁.2.1, hanti₁.2.1]
  have hDne₁ : D₃ ≠ D₁ := by
    intro heq
    have hmem : r₃ ∈ D₁ := heq ▸ hbD₃.2.2.2.2.2.1
    obtain ⟨hr₃K, hr₃W, htC₁⟩ := (overlap_comp_bij hWo hUo φ ψ ht₁).2 r₃ hmem
    have ht_eq : (φ ⟨(ψ.symm ⟨r₃, hr₃K⟩).val, hr₃W⟩).val = t := by
      have h1 : (ψ.symm ⟨r₃, hr₃K⟩).val = (φ.symm ⟨t, ht.1⟩).val :=
        congrArg Subtype.val (ψ.symm_apply_apply _)
      have h2 : (⟨(ψ.symm ⟨r₃, hr₃K⟩).val, hr₃W⟩ : W) = φ.symm ⟨t, ht.1⟩ := Subtype.ext h1
      rw [h2, φ.apply_symm_apply]
    exact hnot.1 (ht_eq ▸ htC₁)
  have hDne₂ : D₃ ≠ D₂ := by
    intro heq
    have hmem : r₃ ∈ D₂ := heq ▸ hbD₃.2.2.2.2.2.1
    obtain ⟨hr₃K, hr₃W, htC₂⟩ := (overlap_comp_bij hWo hUo φ ψ ht₂).2 r₃ hmem
    have ht_eq : (φ ⟨(ψ.symm ⟨r₃, hr₃K⟩).val, hr₃W⟩).val = t := by
      have h1 : (ψ.symm ⟨r₃, hr₃K⟩).val = (φ.symm ⟨t, ht.1⟩).val :=
        congrArg Subtype.val (ψ.symm_apply_apply _)
      have h2 : (⟨(ψ.symm ⟨r₃, hr₃K⟩).val, hr₃W⟩ : W) = φ.symm ⟨t, ht.1⟩ := Subtype.ext h1
      rw [h2, φ.apply_symm_apply]
    exact hnot.2 (ht_eq ▸ htC₂)
  have hp₃_gt : K.a < sInf D₃ := by
    rcases disjoint_intervalComp_order hDne₁ hr₃ hr₀₁ with h | h
    · linarith [hbD₃.1, hbD₃.2.1, hanti₁.2.2]
    · linarith [hbD₁.2.1, hanti₁.2.2]
  have hq₃_lt : sSup D₃ < K.b := by
    rcases disjoint_intervalComp_order hDne₂ hr₃ hr₀₂ with h | h
    · linarith [hbD₂.2.1, hanti₂.2.2]
    · linarith [hbD₃.2.1, hbD₃.2.2.1, hanti₂.2.2]
  rcases overlap_comp_mono_or_anti hUo φ ψ ht with hmono | hanti
  · rcases (overlap_comp_mono_endpoints hWo hUo φ ψ ht hmono).2.1 with h | h
    · exact hu₃_gt.ne' h
    · exact hp₃_gt.ne' h
  · rcases (overlap_comp_anti_endpoints hWo hUo φ ψ ht hanti).2.1 with h | h
    · exact hu₃_gt.ne' h
    · exact hq₃_lt.ne h

/-- Glues two closed arcs `A` and `B` meeting only at their endpoints into `Circle`. -/
private lemma circle_of_two_arcs_subset {X : Type u} [TopologicalSpace X] [T2Space X]
    {A B : Set X} (eA : unitInterval ≃ₜ A) (eB : unitInterval ≃ₜ B)
    (h0 : (eA 0).val = (eB 0).val) (h1 : (eA 1).val = (eB 1).val)
    (hAB_inter : A ∩ B = {(eA 0).val, (eA 1).val}) :
    Nonempty ((A ∪ B : Set X) ≃ₜ Circle) := by
  let A' : Set (A ∪ B : Set X) := Subtype.val ⁻¹' A
  let B' : Set (A ∪ B : Set X) := Subtype.val ⁻¹' B
  have hA_cl : IsClosed A := (isCompact_iff_compactSpace.2 eA.compactSpace).isClosed
  have hB_cl : IsClosed B := (isCompact_iff_compactSpace.2 eB.compactSpace).isClosed
  let p₁ : (A ∪ B : Set X) := ⟨(eA 0).val, Or.inl (eA 0).property⟩
  let p₂ : (A ∪ B : Set X) := ⟨(eA 1).val, Or.inl (eA 1).property⟩
  have hp₁B : p₁ ∈ B' := show (eA 0).val ∈ B from h0 ▸ (eB 0).property
  have hp₂B : p₂ ∈ B' := show (eA 1).val ∈ B from h1 ▸ (eB 1).property
  let eA' : A' ≃ₜ Icc (0 : ℝ) 1 :=
    { toFun := fun z ↦ eA.symm ⟨z.val.val, z.property⟩
      invFun := fun t ↦ ⟨⟨(eA t).val, Or.inl (eA t).property⟩, (eA t).property⟩
      left_inv := fun z ↦
        Subtype.ext (Subtype.ext (congrArg (Subtype.val : A → X) (eA.apply_symm_apply _)))
      right_inv := fun t ↦ eA.symm_apply_apply t
      continuous_toFun :=
        eA.symm.continuous.comp ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)
      continuous_invFun :=
        ((continuous_subtypeVal.comp eA.continuous).subtype_mk _).subtype_mk _ }
  let revIcc : Icc (0 : ℝ) 1 ≃ₜ Icc (0 : ℝ) 1 :=
    { toFun := fun t ↦ ⟨1 - t.val, by linarith [t.property.2], by linarith [t.property.1]⟩
      invFun := fun t ↦ ⟨1 - t.val, by linarith [t.property.2], by linarith [t.property.1]⟩
      left_inv := fun t ↦ Subtype.ext (by ring)
      right_inv := fun t ↦ Subtype.ext (by ring)
      continuous_toFun := (continuous_const.sub continuous_subtypeVal).subtype_mk _
      continuous_invFun := (continuous_const.sub continuous_subtypeVal).subtype_mk _ }
  let eB' : B' ≃ₜ Icc (0 : ℝ) 1 :=
    { toFun := fun z ↦ revIcc (eB.symm ⟨z.val.val, z.property⟩)
      invFun := fun t ↦
        ⟨⟨(eB (revIcc.symm t)).val, Or.inr (eB _).property⟩, (eB _).property⟩
      left_inv := fun z ↦ by
        apply Subtype.ext; apply Subtype.ext
        dsimp only
        rw [revIcc.symm_apply_apply]
        exact congrArg (Subtype.val : B → X) (eB.apply_symm_apply _)
      right_inv := fun t ↦ by
        dsimp only
        have h' : (⟨(eB (revIcc.symm t)).val, (eB _).property⟩ : B) = eB (revIcc.symm t) := rfl
        rw [h', eB.symm_apply_apply, revIcc.apply_symm_apply]
      continuous_toFun := revIcc.continuous.comp
        (eB.symm.continuous.comp ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _))
      continuous_invFun :=
        ((continuous_subtypeVal.comp
          (eB.continuous.comp revIcc.symm.continuous)).subtype_mk _).subtype_mk _ }
  refine homeomorphCircleOfTwoArcs (hA_cl.preimage continuous_subtypeVal)
    (hB_cl.preimage continuous_subtypeVal)
    (by ext z; exact ⟨fun _ ↦ mem_univ _, fun _ ↦ z.property⟩)
    (show p₁ ∈ A' from (eA 0).property) (show p₂ ∈ A' from (eA 1).property) hp₁B hp₂B
    (by
      ext z; constructor
      · rintro ⟨hzA, hzB⟩
        have hzAB : z.val ∈ A ∩ B := ⟨hzA, hzB⟩
        rw [hAB_inter] at hzAB
        rcases hzAB with h' | h'
        · exact Or.inl (Subtype.ext h')
        · exact Or.inr (Subtype.ext h')
      · rintro (rfl | rfl)
        · exact ⟨(eA 0).property, hp₁B⟩
        · exact ⟨(eA 1).property, hp₂B⟩)
    eA' eB'
    (by
      change (eA.symm ⟨(eA 0).val, (eA 0).property⟩).val = 0
      rw [show (⟨(eA 0).val, (eA 0).property⟩ : A) = eA 0 from rfl, eA.symm_apply_apply]; rfl)
    (by
      change (eA.symm ⟨(eA 1).val, (eA 1).property⟩).val = 1
      rw [show (⟨(eA 1).val, (eA 1).property⟩ : A) = eA 1 from rfl, eA.symm_apply_apply]; rfl)
    (by
      change 1 - (eB.symm ⟨(eA 0).val, hp₁B⟩).val = 1
      have h' : (⟨(eA 0).val, hp₁B⟩ : B) = eB 0 := Subtype.ext h0
      rw [h', eB.symm_apply_apply]; norm_num)
    (by
      change 1 - (eB.symm ⟨(eA 1).val, hp₂B⟩).val = 0
      have h' : (⟨(eA 1).val, hp₂B⟩ : B) = eB 1 := Subtype.ext h1
      rw [h', eB.symm_apply_apply]; norm_num)

/-- Preimage of an open interval `(a, b)` inside an open interval chart is open in `X`. -/
private lemma isOpen_chart_Ioo {X : Type u} [TopologicalSpace X] {W : Set X} {I : IntervalSpec}
    (hWo : IsOpen W) (φ : W ≃ₜ I.set) (a b : ℝ) :
    IsOpen {y : X | ∃ hW : y ∈ W, (φ ⟨y, hW⟩).val ∈ Ioo a b} := by
  have heq : {y : X | ∃ hW : y ∈ W, (φ ⟨y, hW⟩).val ∈ Ioo a b} =
      Subtype.val '' (φ ⁻¹' (Subtype.val ⁻¹' Ioo a b)) := by
    ext y; exact ⟨fun ⟨hW, hy⟩ ↦ ⟨⟨y, hW⟩, hy, rfl⟩, fun ⟨⟨_, hW⟩, hy, h⟩ ↦ h ▸ ⟨hW, hy⟩⟩
  rw [heq]
  exact hWo.isOpenMap_subtypeVal _
    ((isOpen_Ioo.preimage continuous_subtypeVal).preimage φ.continuous)

/-- Aligned two-component case: `v₁ ≤ u₂` and `q₁ ≤ p₂` force `X ≃ₜ Circle`. -/
private lemma circle_of_two_components_aligned {X : Type u} [TopologicalSpace X] [T2Space X]
    [PreconnectedSpace X] {W U : Set X} {I K : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U)
    (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set) {t₁ t₂ : ℝ}
    (ht₁ : t₁ ∈ overlapSet φ U) (ht₂ : t₂ ∈ overlapSet φ U)
    (hvu : sSup (intervalComp (overlapSet φ U) t₁) ≤ sInf (intervalComp (overlapSet φ U) t₂))
    (hqp : sSup (intervalComp (overlapSet ψ W) (ψ ⟨(φ.symm ⟨t₁, ht₁.1⟩).val, ht₁.2⟩).val) ≤
      sInf (intervalComp (overlapSet ψ W) (ψ ⟨(φ.symm ⟨t₂, ht₂.1⟩).val, ht₂.2⟩).val)) :
    Nonempty (X ≃ₜ Circle) := by
  let C₁ := intervalComp (overlapSet φ U) t₁
  let C₂ := intervalComp (overlapSet φ U) t₂
  let u₁ := sInf C₁; let v₁ := sSup C₁
  let u₂ := sInf C₂; let v₂ := sSup C₂
  let r₀₁ := (ψ ⟨(φ.symm ⟨t₁, ht₁.1⟩).val, ht₁.2⟩).val
  let r₀₂ := (ψ ⟨(φ.symm ⟨t₂, ht₂.1⟩).val, ht₂.2⟩).val
  let D₁ := intervalComp (overlapSet ψ W) r₀₁
  let D₂ := intervalComp (overlapSet ψ W) r₀₂
  let p₁ := sInf D₁; let q₁ := sSup D₁
  let p₂ := sInf D₂; let q₂ := sSup D₂
  have hbC₁ := intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht₁
  have hbC₂ := intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht₂
  have hr₀₁ : r₀₁ ∈ overlapSet ψ W := by
    refine ⟨(ψ _).property, ?_⟩
    have hsub : ψ.symm ⟨r₀₁, (ψ _).property⟩ = ⟨(φ.symm ⟨t₁, ht₁.1⟩).val, ht₁.2⟩ :=
      ψ.symm_apply_apply _
    rw [hsub]; exact (φ.symm ⟨t₁, ht₁.1⟩).property
  have hr₀₂ : r₀₂ ∈ overlapSet ψ W := by
    refine ⟨(ψ _).property, ?_⟩
    have hsub : ψ.symm ⟨r₀₂, (ψ _).property⟩ = ⟨(φ.symm ⟨t₂, ht₂.1⟩).val, ht₂.2⟩ :=
      ψ.symm_apply_apply _
    rw [hsub]; exact (φ.symm ⟨t₂, ht₂.1⟩).property
  have hbD₁ := intervalComp_bounds K (overlapSet_subset ψ W) (isOpen_overlapSet hWo ψ) hr₀₁
  have hbD₂ := intervalComp_bounds K (overlapSet_subset ψ W) (isOpen_overlapSet hWo ψ) hr₀₂
  obtain ⟨hanti₁, hanti₂, hcover_OW⟩ :=
    two_comp_aligned_structure hWo hUo φ ψ ht₁ ht₂ hvu hqp
  let s₁ := (u₁ + v₁) / 2
  let s₂ := (u₂ + v₂) / 2
  have hs₁Ioo : s₁ ∈ Ioo u₁ v₁ := ⟨by dsimp [s₁]; linarith [hbC₁.2.1],
    by dsimp [s₁]; linarith [hbC₁.2.1]⟩
  have hs₂Ioo : s₂ ∈ Ioo u₂ v₂ := ⟨by dsimp [s₂]; linarith [hbC₂.2.1],
    by dsimp [s₂]; linarith [hbC₂.2.1]⟩
  have hs₁C₁ : s₁ ∈ C₁ := hbC₁.2.2.2.1 hs₁Ioo
  have hs₂C₂ : s₂ ∈ C₂ := hbC₂.2.2.2.1 hs₂Ioo
  have hs₁₂ : s₁ < s₂ := by linarith [hs₁Ioo.2, hvu, hs₂Ioo.1]
  have hIcc_s : Icc s₁ s₂ ⊆ I.set := fun t ht ↦
    I.Ioo_subset ⟨by linarith [hbC₁.1, hs₁Ioo.1, ht.1], by linarith [ht.2, hs₂Ioo.2, hbC₂.2.2.1]⟩
  let r₁ := (ψ ⟨(φ.symm ⟨s₁, hs₁C₁.1.1⟩).val, hs₁C₁.1.2⟩).val
  let r₂ := (ψ ⟨(φ.symm ⟨s₂, hs₂C₂.1.1⟩).val, hs₂C₂.1.2⟩).val
  have hr₁D₁ : r₁ ∈ D₁ := (overlap_comp_bij hWo hUo φ ψ ht₁).1 s₁ hs₁C₁ |>.2.2
  have hr₂D₂ : r₂ ∈ D₂ := (overlap_comp_bij hWo hUo φ ψ ht₂).1 s₂ hs₂C₂ |>.2.2
  have hr₁Ioo : r₁ ∈ Ioo p₁ q₁ := by
    have hmidL : (u₁ + s₁) / 2 ∈ Ioo u₁ v₁ :=
      ⟨by linarith [hs₁Ioo.1], by linarith [hs₁Ioo.1, hs₁Ioo.2]⟩
    have hmidR : (s₁ + v₁) / 2 ∈ Ioo u₁ v₁ :=
      ⟨by linarith [hs₁Ioo.1, hs₁Ioo.2], by linarith [hs₁Ioo.2]⟩
    have h1 := hanti₁ s₁ ((s₁ + v₁) / 2) hs₁C₁ (hbC₁.2.2.2.1 hmidR) (by linarith [hs₁Ioo.2])
    have h2 := hanti₁ ((u₁ + s₁) / 2) s₁ (hbC₁.2.2.2.1 hmidL) hs₁C₁ (by linarith [hs₁Ioo.1])
    exact ⟨lt_of_le_of_lt (hbD₁.2.2.2.2.1 ((overlap_comp_bij hWo hUo φ ψ ht₁).1 _
        (hbC₁.2.2.2.1 hmidR)).2.2).1 h1,
      lt_of_lt_of_le h2 (hbD₁.2.2.2.2.1 ((overlap_comp_bij hWo hUo φ ψ ht₁).1 _
        (hbC₁.2.2.2.1 hmidL)).2.2).2⟩
  have hr₂Ioo : r₂ ∈ Ioo p₂ q₂ := by
    have hmidL : (u₂ + s₂) / 2 ∈ Ioo u₂ v₂ :=
      ⟨by linarith [hs₂Ioo.1], by linarith [hs₂Ioo.1, hs₂Ioo.2]⟩
    have hmidR : (s₂ + v₂) / 2 ∈ Ioo u₂ v₂ :=
      ⟨by linarith [hs₂Ioo.1, hs₂Ioo.2], by linarith [hs₂Ioo.2]⟩
    have h1 := hanti₂ s₂ ((s₂ + v₂) / 2) hs₂C₂ (hbC₂.2.2.2.1 hmidR) (by linarith [hs₂Ioo.2])
    have h2 := hanti₂ ((u₂ + s₂) / 2) s₂ (hbC₂.2.2.2.1 hmidL) hs₂C₂ (by linarith [hs₂Ioo.1])
    exact ⟨lt_of_le_of_lt (hbD₂.2.2.2.2.1 ((overlap_comp_bij hWo hUo φ ψ ht₂).1 _
        (hbC₂.2.2.2.1 hmidR)).2.2).1 h1,
      lt_of_lt_of_le h2 (hbD₂.2.2.2.2.1 ((overlap_comp_bij hWo hUo φ ψ ht₂).1 _
        (hbC₂.2.2.2.1 hmidL)).2.2).2⟩
  have hr₁₂ : r₁ < r₂ := by linarith [hr₁Ioo.2, hqp, hr₂Ioo.1]
  have hIcc_r : Icc r₁ r₂ ⊆ K.set := fun r hr ↦
    K.Ioo_subset ⟨by linarith [hbD₁.1, hr₁Ioo.1, hr.1], by linarith [hr.2, hr₂Ioo.2, hbD₂.2.2.1]⟩
  let A : Set X := {x | ∃ hW : x ∈ W, (φ ⟨x, hW⟩).val ∈ Icc s₁ s₂}
  let B : Set X := {x | ∃ hU : x ∈ U, (ψ ⟨x, hU⟩).val ∈ Icc r₁ r₂}
  let eA : unitInterval ≃ₜ A := arcOfChart φ hs₁₂ hIcc_s
  let eB : unitInterval ≃ₜ B := arcOfChart ψ hr₁₂ hIcc_r
  have heA0 : (eA 0).val = (φ.symm ⟨s₁, hs₁C₁.1.1⟩).val := by simp [eA, arcOfChart]
  have heA1 : (eA 1).val = (φ.symm ⟨s₂, hs₂C₂.1.1⟩).val := by simp [eA, arcOfChart]
  have heB0 : (eB 0).val = (φ.symm ⟨s₁, hs₁C₁.1.1⟩).val := by
    have h1 : (eB 0).val = (ψ.symm ⟨r₁, hr₁D₁.1.1⟩).val := by simp [eB, arcOfChart]
    rw [h1]
    have h2 : (⟨r₁, hr₁D₁.1.1⟩ : K.set) = ψ ⟨(φ.symm ⟨s₁, hs₁C₁.1.1⟩).val, hs₁C₁.1.2⟩ := rfl
    rw [h2, ψ.symm_apply_apply]
  have heB1 : (eB 1).val = (φ.symm ⟨s₂, hs₂C₂.1.1⟩).val := by
    have h1 : (eB 1).val = (ψ.symm ⟨r₂, hr₂D₂.1.1⟩).val := by simp [eB, arcOfChart]
    rw [h1]
    have h2 : (⟨r₂, hr₂D₂.1.1⟩ : K.set) = ψ ⟨(φ.symm ⟨s₂, hs₂C₂.1.1⟩).val, hs₂C₂.1.2⟩ := rfl
    rw [h2, ψ.symm_apply_apply]
  have hAB_inter : A ∩ B = {(eA 0).val, (eA 1).val} := by
    ext x; constructor
    · rintro ⟨⟨hxW, hφx⟩, ⟨hxU, hψx⟩⟩
      let s := (φ ⟨x, hxW⟩).val
      have hsOW : s ∈ overlapSet φ U := ⟨(φ ⟨x, hxW⟩).property, by
        have : (φ.symm (φ ⟨x, hxW⟩)).val = x := congrArg Subtype.val (φ.symm_apply_apply _)
        simpa [s] using this.symm ▸ hxU⟩
      have hψ_eq : (ψ ⟨(φ.symm ⟨s, hsOW.1⟩).val, hsOW.2⟩).val = (ψ ⟨x, hxU⟩).val := by
        have h1 : (φ.symm ⟨s, hsOW.1⟩).val = x := congrArg Subtype.val (φ.symm_apply_apply ⟨x, hxW⟩)
        exact congrArg (fun z : U ↦ (ψ z).val) (Subtype.ext h1)
      rcases hcover_OW s hsOW with hsC₁ | hsC₂
      · left
        rcases eq_or_lt_of_le hφx.1 with hs_eq | hlt
        · rw [heA0]
          have h1 : (⟨s₁, hs₁C₁.1.1⟩ : I.set) = φ ⟨x, hxW⟩ := Subtype.ext hs_eq
          rw [h1, φ.symm_apply_apply]
        · exfalso; have hlt' := hanti₁ s₁ s hs₁C₁ hsC₁ hlt; rw [hψ_eq] at hlt'; linarith [hψx.1]
      · right
        rcases eq_or_lt_of_le hφx.2 with hs_eq | hlt
        · rw [heA1]
          have h1 : (⟨s₂, hs₂C₂.1.1⟩ : I.set) = φ ⟨x, hxW⟩ := Subtype.ext hs_eq.symm
          rw [h1, φ.symm_apply_apply]
          rfl
        · exfalso; have hlt' := hanti₂ s s₂ hsC₂ hs₂C₂ hlt; rw [hψ_eq] at hlt'; linarith [hψx.2]
    · rintro (rfl | rfl)
      · exact ⟨(eA 0).property, heA0.symm ▸ heB0 ▸ (eB 0).property⟩
      · exact ⟨(eA 1).property, heA1.symm ▸ heB1 ▸ (eB 1).property⟩
  obtain ⟨eCirc⟩ :=
    circle_of_two_arcs_subset eA eB (heA0.trans heB0.symm) (heA1.trans heB1.symm) hAB_inter
  have hAB_open : IsOpen (A ∪ B) := by
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    have hW_open := isOpen_chart_Ioo hWo φ
    have hU_open := isOpen_chart_Ioo hUo ψ
    have hC₁_sub : {y : X | ∃ hW : y ∈ W, (φ ⟨y, hW⟩).val ∈ Ioo u₁ v₁} ⊆ A ∪ B := by
      rintro y ⟨hyW, hy⟩
      rcases le_or_gt s₁ (φ ⟨y, hyW⟩).val with hge | hlt
      · exact Or.inl ⟨hyW, hge, le_trans hy.2.le (le_trans hvu hs₂Ioo.1.le)⟩
      · right
        have hyC₁ : (φ ⟨y, hyW⟩).val ∈ C₁ := hbC₁.2.2.2.1 hy
        have hyU : y ∈ U := by
          have h1 : (φ.symm ⟨(φ ⟨y, hyW⟩).val, hyC₁.1.1⟩).val = y :=
            congrArg Subtype.val (φ.symm_apply_apply ⟨y, hyW⟩)
          exact h1 ▸ hyC₁.1.2
        have hψy : (ψ ⟨y, hyU⟩).val =
            (ψ ⟨(φ.symm ⟨(φ ⟨y, hyW⟩).val, hyC₁.1.1⟩).val, hyC₁.1.2⟩).val :=
          congrArg (fun z : U ↦ (ψ z).val)
            (Subtype.ext (congrArg Subtype.val (φ.symm_apply_apply ⟨y, hyW⟩)).symm)
        have hgt := hanti₁ _ s₁ hyC₁ hs₁C₁ hlt
        have hyD₁ : (ψ ⟨y, hyU⟩).val ∈ D₁ :=
          hψy ▸ ((overlap_comp_bij hWo hUo φ ψ ht₁).1 _ hyC₁).2.2
        exact ⟨hyU, by linarith [hψy],
          le_trans (hbD₁.2.2.2.2.1 hyD₁).2 (le_trans hqp hr₂Ioo.1.le)⟩
    have hC₂_sub : {y : X | ∃ hW : y ∈ W, (φ ⟨y, hW⟩).val ∈ Ioo u₂ v₂} ⊆ A ∪ B := by
      rintro y ⟨hyW, hy⟩
      rcases le_or_gt (φ ⟨y, hyW⟩).val s₂ with hle | hgt
      · exact Or.inl ⟨hyW, le_trans hs₁Ioo.2.le (le_trans hvu hy.1.le), hle⟩
      · right
        have hyC₂ : (φ ⟨y, hyW⟩).val ∈ C₂ := hbC₂.2.2.2.1 hy
        have hyU : y ∈ U := by
          have h1 : (φ.symm ⟨(φ ⟨y, hyW⟩).val, hyC₂.1.1⟩).val = y :=
            congrArg Subtype.val (φ.symm_apply_apply ⟨y, hyW⟩)
          exact h1 ▸ hyC₂.1.2
        have hψy : (ψ ⟨y, hyU⟩).val =
            (ψ ⟨(φ.symm ⟨(φ ⟨y, hyW⟩).val, hyC₂.1.1⟩).val, hyC₂.1.2⟩).val :=
          congrArg (fun z : U ↦ (ψ z).val)
            (Subtype.ext (congrArg Subtype.val (φ.symm_apply_apply ⟨y, hyW⟩)).symm)
        have hlt := hanti₂ s₂ _ hs₂C₂ hyC₂ hgt
        have hyD₂ : (ψ ⟨y, hyU⟩).val ∈ D₂ :=
          hψy ▸ ((overlap_comp_bij hWo hUo φ ψ ht₂).1 _ hyC₂).2.2
        exact ⟨hyU, le_trans hr₁Ioo.2.le (le_trans hqp (hbD₂.2.2.2.2.1 hyD₂).1), by linarith [hψy]⟩
    rcases hx with ⟨hxW, hφx⟩ | ⟨hxU, hψx⟩
    · rcases eq_or_lt_of_le hφx.1 with heq₁ | hgt₁
      · exact ⟨_, hC₁_sub, hW_open u₁ v₁, ⟨hxW, heq₁ ▸ hs₁Ioo⟩⟩
      · rcases eq_or_lt_of_le hφx.2 with heq₂ | hlt₂
        · exact ⟨_, hC₂_sub, hW_open u₂ v₂, ⟨hxW, heq₂ ▸ hs₂Ioo⟩⟩
        · exact ⟨{y : X | ∃ hW : y ∈ W, (φ ⟨y, hW⟩).val ∈ Ioo s₁ s₂},
            fun _ ⟨hyW, hy⟩ ↦ Or.inl ⟨hyW, hy.1.le, hy.2.le⟩, hW_open s₁ s₂, ⟨hxW, hgt₁, hlt₂⟩⟩
    · rcases eq_or_lt_of_le hψx.1 with heq₁ | hgt₁
      · have hx_eq : x = (eA 0).val := by
          rw [heA0, ← heB0]
          have h1 : (⟨r₁, hr₁D₁.1.1⟩ : K.set) = ψ ⟨x, hxU⟩ := Subtype.ext heq₁
          have h2 : (eB 0).val = (ψ.symm ⟨r₁, hr₁D₁.1.1⟩).val := by simp [eB, arcOfChart]
          rw [h2, h1, ψ.symm_apply_apply]
        exact ⟨_, hC₁_sub, hW_open u₁ v₁, hx_eq ▸ ⟨(eA 0).property.1, by
          have : (φ ⟨(eA 0).val, (eA 0).property.1⟩).val = s₁ := by
            have h1 : (⟨(eA 0).val, (eA 0).property.1⟩ : W) = φ.symm ⟨s₁, hs₁C₁.1.1⟩ :=
              Subtype.ext heA0
            rw [h1, φ.apply_symm_apply]
          exact this.symm ▸ hs₁Ioo⟩⟩
      · rcases eq_or_lt_of_le hψx.2 with heq₂ | hlt₂
        · have hx_eq : x = (eA 1).val := by
            rw [heA1, ← heB1]
            have h1 : (⟨r₂, hr₂D₂.1.1⟩ : K.set) = ψ ⟨x, hxU⟩ := Subtype.ext heq₂.symm
            have h2 : (eB 1).val = (ψ.symm ⟨r₂, hr₂D₂.1.1⟩).val := by simp [eB, arcOfChart]
            rw [h2, h1, ψ.symm_apply_apply]
          exact ⟨_, hC₂_sub, hW_open u₂ v₂, hx_eq ▸ ⟨(eA 1).property.1, by
            have : (φ ⟨(eA 1).val, (eA 1).property.1⟩).val = s₂ := by
              have h1 : (⟨(eA 1).val, (eA 1).property.1⟩ : W) = φ.symm ⟨s₂, hs₂C₂.1.1⟩ :=
                Subtype.ext heA1
              rw [h1, φ.apply_symm_apply]
            exact this.symm ▸ hs₂Ioo⟩⟩
        · exact ⟨{y : X | ∃ hU : y ∈ U, (ψ ⟨y, hU⟩).val ∈ Ioo r₁ r₂},
            fun _ ⟨hyU, hy⟩ ↦ Or.inr ⟨hyU, hy.1.le, hy.2.le⟩, hU_open r₁ r₂, ⟨hxU, hgt₁, hlt₂⟩⟩
  have hAB_closed : IsClosed (A ∪ B) :=
    (isCompact_iff_compactSpace.2 eCirc.symm.compactSpace).isClosed
  have hAB_univ : A ∪ B = univ :=
    IsClopen.eq_univ ⟨hAB_closed, hAB_open⟩ ⟨(eA 0).val, Or.inl (eA 0).property⟩
  exact ⟨((Homeomorph.Set.univ X).symm.trans (Homeomorph.setCongr hAB_univ.symm)).trans eCirc⟩

/-- Two distinct overlap components between two interval charts in a connected Hausdorff space
force `X ≃ₜ Circle`. -/
private lemma circle_of_two_components {X : Type u} [TopologicalSpace X] [T2Space X]
    [PreconnectedSpace X] {W U : Set X} {I K : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U)
    (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set) {t₁ t₂ : ℝ}
    (ht₁ : t₁ ∈ overlapSet φ U) (ht₂ : t₂ ∈ overlapSet φ U)
    (hne : intervalComp (overlapSet φ U) t₁ ≠ intervalComp (overlapSet φ U) t₂) :
    Nonempty (X ≃ₜ Circle) := by
  have hbbI : ∀ x ∈ overlapSet φ U, BddBelow (intervalComp (overlapSet φ U) x) ∧
      BddAbove (intervalComp (overlapSet φ U) x) := fun _ _ ↦
    ⟨⟨I.a, fun _ h ↦ (I.subset_Icc h.1.1).1⟩, ⟨I.b, fun _ h ↦ (I.subset_Icc h.1.1).2⟩⟩
  have hbbK : ∀ x ∈ overlapSet ψ W, BddBelow (intervalComp (overlapSet ψ W) x) ∧
      BddAbove (intervalComp (overlapSet ψ W) x) := fun _ _ ↦
    ⟨⟨K.a, fun _ h ↦ (K.subset_Icc h.1.1).1⟩, ⟨K.b, fun _ h ↦ (K.subset_Icc h.1.1).2⟩⟩
  have hstep : ∀ (a b : ℝ) (ha : a ∈ overlapSet φ U) (hb : b ∈ overlapSet φ U),
      intervalComp (overlapSet φ U) a ≠ intervalComp (overlapSet φ U) b →
      sSup (intervalComp (overlapSet φ U) a) ≤ sInf (intervalComp (overlapSet φ U) b) →
      Nonempty (X ≃ₜ Circle) := by
    intro a b ha hb hab hle
    let r₁ := (ψ ⟨(φ.symm ⟨a, ha.1⟩).val, ha.2⟩).val
    let r₂ := (ψ ⟨(φ.symm ⟨b, hb.1⟩).val, hb.2⟩).val
    have hr₁ : r₁ ∈ overlapSet ψ W := by
      refine ⟨(ψ _).property, ?_⟩
      have hsub : ψ.symm ⟨r₁, (ψ _).property⟩ = ⟨(φ.symm ⟨a, ha.1⟩).val, ha.2⟩ :=
        ψ.symm_apply_apply _
      rw [hsub]; exact (φ.symm ⟨a, ha.1⟩).property
    have hr₂ : r₂ ∈ overlapSet ψ W := by
      refine ⟨(ψ _).property, ?_⟩
      have hsub : ψ.symm ⟨r₂, (ψ _).property⟩ = ⟨(φ.symm ⟨b, hb.1⟩).val, hb.2⟩ :=
        ψ.symm_apply_apply _
      rw [hsub]; exact (φ.symm ⟨b, hb.1⟩).property
    have hDne : intervalComp (overlapSet ψ W) r₁ ≠ intervalComp (overlapSet ψ W) r₂ := by
      intro heq
      have hmem : r₂ ∈ intervalComp (overlapSet ψ W) r₁ :=
        heq ▸ ⟨hr₂, by simp [hr₂]⟩
      obtain ⟨hr₂K, hr₂W, hbCa⟩ := (overlap_comp_bij hWo hUo φ ψ ha).2 r₂ hmem
      have hb_eq : (φ ⟨(ψ.symm ⟨r₂, hr₂K⟩).val, hr₂W⟩).val = b := by
        have h1 : (ψ.symm ⟨r₂, hr₂K⟩).val = (φ.symm ⟨b, hb.1⟩).val :=
          congrArg Subtype.val (ψ.symm_apply_apply _)
        have h2 : (⟨(ψ.symm ⟨r₂, hr₂K⟩).val, hr₂W⟩ : W) = φ.symm ⟨b, hb.1⟩ := Subtype.ext h1
        rw [h2, φ.apply_symm_apply]
      exact hab (intervalComp_eq_of_mem (hb_eq ▸ hbCa)).symm
    rcases disjoint_intervalComp_order hDne hr₁ hr₂ with hqp | hqp
    · exact circle_of_two_components_aligned hWo hUo φ ψ ha hb hle hqp
    · let ψ' : U ≃ₜ K.neg.set := ψ.trans K.negHomeo
      have hneg_comp : ∀ (r : ℝ) (hr : r ∈ overlapSet ψ W),
          intervalComp (overlapSet ψ' W) (-r) = Neg.neg '' intervalComp (overlapSet ψ W) r := by
        intro r _
        have hO'_eq : overlapSet ψ' W = Neg.neg '' overlapSet ψ W := by
          ext s; constructor
          · rintro ⟨hs, hsW⟩
            refine ⟨-s, ⟨?_, ?_⟩, neg_neg s⟩
            · simpa [IntervalSpec.negHomeo] using (K.negHomeo.symm ⟨s, hs⟩).property
            · simpa [ψ', IntervalSpec.negHomeo] using hsW
          · rintro ⟨z, ⟨hz, hzW⟩, rfl⟩
            refine ⟨(K.negHomeo ⟨z, hz⟩).property, ?_⟩
            simpa [ψ', IntervalSpec.negHomeo] using hzW
        ext s; rw [hO'_eq]; constructor
        · rintro ⟨⟨z, hz, rfl⟩, hseg⟩
          refine ⟨z, ⟨hz, fun w hw ↦ ?_⟩, rfl⟩
          have hnw : -w ∈ Icc (min (-r) (-z)) (max (-r) (-z)) := by
            refine ⟨?_, ?_⟩
            · rcases le_total r z with h | h
              · rw [min_eq_right (neg_le_neg h)]; linarith [hw.2, max_eq_right h]
              · rw [min_eq_left (neg_le_neg h)]; linarith [hw.2, max_eq_left h]
            · rcases le_total r z with h | h
              · rw [max_eq_left (neg_le_neg h)]; linarith [hw.1, min_eq_left h]
              · rw [max_eq_right (neg_le_neg h)]; linarith [hw.1, min_eq_right h]
          obtain ⟨y, hy, hyw⟩ := hseg hnw
          have : y = w := by linarith
          rwa [← this]
        · rintro ⟨z, ⟨hz, hseg⟩, rfl⟩
          refine ⟨⟨z, hz, rfl⟩, fun w hw ↦ ?_⟩
          refine ⟨-w, hseg ?_, neg_neg w⟩
          refine ⟨?_, ?_⟩
          · rcases le_total r z with h | h
            · rw [min_eq_left h]; linarith [hw.2, max_eq_left (neg_le_neg h)]
            · rw [min_eq_right h]; linarith [hw.2, max_eq_right (neg_le_neg h)]
          · rcases le_total r z with h | h
            · rw [max_eq_right h]; linarith [hw.1, min_eq_right (neg_le_neg h)]
            · rw [max_eq_left h]; linarith [hw.1, min_eq_left (neg_le_neg h)]
      have hqp' : sSup (intervalComp (overlapSet ψ' W) (-r₁)) ≤
          sInf (intervalComp (overlapSet ψ' W) (-r₂)) := by
        rw [hneg_comp r₁ hr₁, hneg_comp r₂ hr₂]
        have hne₁ : (intervalComp (overlapSet ψ W) r₁).Nonempty := ⟨r₁, ⟨hr₁, by simp [hr₁]⟩⟩
        have hne₂ : (intervalComp (overlapSet ψ W) r₂).Nonempty := ⟨r₂, ⟨hr₂, by simp [hr₂]⟩⟩
        refine csSup_le (hne₁.image _) ?_
        rintro _ ⟨x, hx, rfl⟩
        refine le_csInf (hne₂.image _) ?_
        rintro _ ⟨y, hy, rfl⟩
        have hx' : sInf (intervalComp (overlapSet ψ W) r₁) ≤ x :=
          csInf_le (hbbK r₁ hr₁).1 hx
        have hy' : y ≤ sSup (intervalComp (overlapSet ψ W) r₂) :=
          le_csSup (hbbK r₂ hr₂).2 hy
        linarith
      exact circle_of_two_components_aligned hWo hUo φ ψ' ha hb hle hqp'
  rcases disjoint_intervalComp_order hne ht₁ ht₂ with hle | hle
  · exact hstep t₁ t₂ ht₁ ht₂ hne hle
  · exact hstep t₂ t₁ ht₂ ht₁ hne.symm hle

end TwoComponentCircle

/-! ### Gluing two charts along a single overlap component -/

section OneComponentGlue

/-- Helper: continuity of the forward gluing map in `glue_left_right`. -/
private lemma glue_left_right_cont_to {X : Type u} [TopologicalSpace X] {W U : Set X}
    {I K I' : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U) (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set)
    {m n : ℝ} (hW_right : ∀ x (hxW : x ∈ W), m ≤ (φ ⟨x, hxW⟩).val →
      ∃ hxU : x ∈ U, n ≤ (ψ ⟨x, hxU⟩).val)
    (hU_left : ∀ x (hxU : x ∈ U), (ψ ⟨x, hxU⟩).val ≤ n →
      ∃ hxW : x ∈ W, (φ ⟨x, hxW⟩).val ≤ m)
    (toFun : (W ∪ U : Set X) → I'.set)
    (htoFun_W_le : ∀ x (hxW : x ∈ W), (φ ⟨x, hxW⟩).val ≤ m →
      (toFun ⟨x, Or.inl hxW⟩).val = (φ ⟨x, hxW⟩).val)
    (htoFun_U_ge : ∀ x (hxU : x ∈ U), n ≤ (ψ ⟨x, hxU⟩).val →
      (toFun ⟨x, Or.inr hxU⟩).val = (ψ ⟨x, hxU⟩).val + (m - n)) :
    Continuous toFun := by
  rw [continuous_iff_continuousAt]
  intro x
  refine tendsto_subtype_rng.2 ?_
  change ContinuousAt (fun y : (W ∪ U : Set X) ↦ (toFun y).val) x
  by_cases h1 : ∃ hW : x.val ∈ W, (φ ⟨x.val, hW⟩).val < m
  · obtain ⟨hxW, hlt⟩ := h1
    let V : Set (W ∪ U : Set X) := {y | ∃ hW : y.val ∈ W, (φ ⟨y.val, hW⟩).val < m}
    have hVo : IsOpen V := by
      have hV_X : IsOpen {y : X | ∃ hW : y ∈ W, (φ ⟨y, hW⟩).val < m} := by
        have heq : {y : X | ∃ hW : y ∈ W, (φ ⟨y, hW⟩).val < m} =
            Subtype.val '' (φ ⁻¹' (Subtype.val ⁻¹' Iio m)) := by
          ext y; exact ⟨fun ⟨hW, hy⟩ ↦ ⟨⟨y, hW⟩, hy, rfl⟩, fun ⟨⟨_, hW⟩, hy, h⟩ ↦ h ▸ ⟨hW, hy⟩⟩
        rw [heq]
        exact hWo.isOpenMap_subtypeVal _
          ((isOpen_Iio.preimage continuous_subtypeVal).preimage φ.continuous)
      exact hV_X.preimage continuous_subtypeVal
    have hWsub : ContinuousOn (fun y : (W ∪ U : Set X) ↦ (toFun y).val) V := by
      rw [continuousOn_iff_continuous_domRestrict]
      have hmap : Continuous (fun y : V ↦ (⟨y.val.val, y.property.1⟩ : W)) :=
        (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      exact (continuous_subtypeVal.comp (φ.continuous.comp hmap)).congr fun y ↦
        (htoFun_W_le y.val.val y.property.1 y.property.2.le).symm
    exact hWsub.continuousAt (hVo.mem_nhds ⟨hxW, hlt⟩)
  · by_cases h2 : ∃ hU : x.val ∈ U, n < (ψ ⟨x.val, hU⟩).val
    · obtain ⟨hxU, hgt⟩ := h2
      let V : Set (W ∪ U : Set X) := {y | ∃ hU : y.val ∈ U, n < (ψ ⟨y.val, hU⟩).val}
      have hVo : IsOpen V := by
        have hV_X : IsOpen {y : X | ∃ hU : y ∈ U, n < (ψ ⟨y, hU⟩).val} := by
          have heq : {y : X | ∃ hU : y ∈ U, n < (ψ ⟨y, hU⟩).val} =
              Subtype.val '' (ψ ⁻¹' (Subtype.val ⁻¹' Ioi n)) := by
            ext y; exact ⟨fun ⟨hU, hy⟩ ↦ ⟨⟨y, hU⟩, hy, rfl⟩, fun ⟨⟨_, hU⟩, hy, h⟩ ↦ h ▸ ⟨hU, hy⟩⟩
          rw [heq]
          exact hUo.isOpenMap_subtypeVal _
            ((isOpen_Ioi.preimage continuous_subtypeVal).preimage ψ.continuous)
        exact hV_X.preimage continuous_subtypeVal
      have hUsub : ContinuousOn (fun y : (W ∪ U : Set X) ↦ (toFun y).val) V := by
        rw [continuousOn_iff_continuous_domRestrict]
        have hmap : Continuous (fun y : V ↦ (⟨y.val.val, y.property.1⟩ : U)) :=
          (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        exact ((continuous_subtypeVal.comp (ψ.continuous.comp hmap)).add continuous_const).congr
          fun y ↦ (htoFun_U_ge y.val.val y.property.1 y.property.2.le).symm
      exact hUsub.continuousAt (hVo.mem_nhds ⟨hxU, hgt⟩)
    · have hxWU : x.val ∈ W ∧ x.val ∈ U := by
        rcases x.property with hxW | hxU
        · exact ⟨hxW, (hW_right x.val hxW (not_lt.1 fun hlt ↦ h1 ⟨hxW, hlt⟩)).1⟩
        · exact ⟨(hU_left x.val hxU (not_lt.1 fun hgt ↦ h2 ⟨hxU, hgt⟩)).1, hxU⟩
      have hφx : (φ ⟨x.val, hxWU.1⟩).val = m :=
        le_antisymm (hU_left x.val hxWU.2 (not_lt.1 fun hgt ↦ h2 ⟨hxWU.2, hgt⟩)).2
          (not_lt.1 fun hlt ↦ h1 ⟨hxWU.1, hlt⟩)
      have hψx : (ψ ⟨x.val, hxWU.2⟩).val = n :=
        le_antisymm (not_lt.1 fun hgt ↦ h2 ⟨hxWU.2, hgt⟩) (hW_right x.val hxWU.1 hφx.ge).2
      have htx : (toFun x).val = m := (htoFun_W_le x.val hxWU.1 hφx.le).trans hφx
      rw [ContinuousAt, htx, Metric.tendsto_nhds]
      intro ε hε
      have hW_ball : IsOpen {y : X | ∃ hW : y ∈ W, |(φ ⟨y, hW⟩).val - m| < ε} := by
        have heq : {y : X | ∃ hW : y ∈ W, |(φ ⟨y, hW⟩).val - m| < ε} =
            Subtype.val '' (φ ⁻¹' (Subtype.val ⁻¹' Metric.ball m ε)) := by
          ext y; constructor
          · rintro ⟨hW, hy⟩; exact ⟨⟨y, hW⟩, by simpa [Metric.mem_ball, Real.dist_eq] using hy, rfl⟩
          · rintro ⟨⟨y, hW⟩, hy, rfl⟩; exact ⟨hW, by simpa [Metric.mem_ball, Real.dist_eq] using hy⟩
        rw [heq]
        exact hWo.isOpenMap_subtypeVal _
          ((Metric.isOpen_ball.preimage continuous_subtypeVal).preimage φ.continuous)
      have hU_ball : IsOpen {y : X | ∃ hU : y ∈ U, |(ψ ⟨y, hU⟩).val - n| < ε} := by
        have heq : {y : X | ∃ hU : y ∈ U, |(ψ ⟨y, hU⟩).val - n| < ε} =
            Subtype.val '' (ψ ⁻¹' (Subtype.val ⁻¹' Metric.ball n ε)) := by
          ext y; constructor
          · rintro ⟨hU, hy⟩; exact ⟨⟨y, hU⟩, by simpa [Metric.mem_ball, Real.dist_eq] using hy, rfl⟩
          · rintro ⟨⟨y, hU⟩, hy, rfl⟩; exact ⟨hU, by simpa [Metric.mem_ball, Real.dist_eq] using hy⟩
        rw [heq]
        exact hUo.isOpenMap_subtypeVal _
          ((Metric.isOpen_ball.preimage continuous_subtypeVal).preimage ψ.continuous)
      let N : Set (W ∪ U : Set X) := Subtype.val ⁻¹'
        ({y : X | ∃ hW : y ∈ W, |(φ ⟨y, hW⟩).val - m| < ε} ∩
          {y : X | ∃ hU : y ∈ U, |(ψ ⟨y, hU⟩).val - n| < ε})
      have hNo : IsOpen N := (hW_ball.inter hU_ball).preimage continuous_subtypeVal
      have hxN : x ∈ N := ⟨⟨hxWU.1, by simp [hφx, hε]⟩, ⟨hxWU.2, by simp [hψx, hε]⟩⟩
      filter_upwards [hNo.mem_nhds hxN] with y ⟨⟨hyW, hφy⟩, ⟨hyU, hψy⟩⟩
      rw [Real.dist_eq]
      by_cases hy : (φ ⟨y.val, hyW⟩).val ≤ m
      · have h3 : (toFun y).val = (φ ⟨y.val, hyW⟩).val := htoFun_W_le y.val hyW hy
        rwa [h3]
      · have hge : n ≤ (ψ ⟨y.val, hyU⟩).val := (hW_right y.val hyW (le_of_not_ge hy)).2
        have h3 : (toFun y).val = (ψ ⟨y.val, hyU⟩).val + (m - n) := htoFun_U_ge y.val hyU hge
        rw [h3]
        have : (ψ ⟨y.val, hyU⟩).val + (m - n) - m = (ψ ⟨y.val, hyU⟩).val - n := by ring
        rwa [this]

/-- Helper: continuity of the inverse gluing map in `glue_left_right`. -/
private lemma glue_left_right_cont_inv {X : Type u} [TopologicalSpace X] {W U : Set X}
    {I K I' : IntervalSpec} (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set)
    {m n : ℝ} (hm : m ∈ Ioo I.a I.b) (hn : n ∈ Ioo K.a K.b)
    (hbackL : ∀ t, t ∈ I'.set → t ≤ m → t ∈ I.set)
    (hbackR : ∀ t, t ∈ I'.set → m ≤ t → t - (m - n) ∈ K.set)
    (hW_right : ∀ x (hxW : x ∈ W), m ≤ (φ ⟨x, hxW⟩).val →
      ∃ hxU : x ∈ U, n ≤ (ψ ⟨x, hxU⟩).val)
    (h_iff_gt : ∀ x (hxW : x ∈ W) (hxU : x ∈ U),
      m < (φ ⟨x, hxW⟩).val ↔ n < (ψ ⟨x, hxU⟩).val)
    (invFun : I'.set → (W ∪ U : Set X))
    (hinvL : ∀ (t : I'.set) (h : t.val ≤ m),
      (invFun t).val = (φ.symm ⟨t.val, hbackL t.val t.property h⟩).val)
    (hinvR : ∀ (t : I'.set) (h : ¬ t.val ≤ m),
      (invFun t).val = (ψ.symm ⟨t.val - (m - n), hbackR t.val t.property (le_of_not_ge h)⟩).val) :
    Continuous invFun := by
  rw [continuous_iff_continuousAt]
  intro t
  refine tendsto_subtype_rng.2 ?_
  change ContinuousAt (fun s : I'.set ↦ (invFun s).val) t
  rcases lt_trichotomy t.val m with hlt | heq | hgt
  · let V : Set I'.set := Subtype.val ⁻¹' Iio m
    have hVo : IsOpen V := isOpen_Iio.preimage continuous_subtypeVal
    have hsub : ContinuousOn (fun s : I'.set ↦ (invFun s).val) V := by
      rw [continuousOn_iff_continuous_domRestrict]
      have hmap : Continuous (fun s : V ↦
          (⟨s.val.val, hbackL s.val.val s.val.property s.property.le⟩ : I.set)) :=
        (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      exact (continuous_subtypeVal.comp (φ.symm.continuous.comp hmap)).congr fun s ↦
        (hinvL s.val s.property.le).symm
    exact hsub.continuousAt (hVo.mem_nhds hlt)
  · have hinv_m : (invFun t).val = (φ.symm ⟨m, I.Ioo_subset hm⟩).val :=
      (hinvL t heq.le).trans (congrArg (fun z : I.set ↦ (φ.symm z).val) (Subtype.ext heq))
    have hinv_n : (invFun t).val = (ψ.symm ⟨n, K.Ioo_subset hn⟩).val := by
      have hW : (invFun t).val ∈ W := hinv_m ▸ (φ.symm ⟨m, I.Ioo_subset hm⟩).property
      have hφm : (φ ⟨(invFun t).val, hW⟩).val = m := by
        have h1 : (⟨(invFun t).val, hW⟩ : W) = φ.symm ⟨m, I.Ioo_subset hm⟩ := Subtype.ext hinv_m
        rw [h1, φ.apply_symm_apply]
      obtain ⟨hU, hge⟩ := hW_right (invFun t).val hW hφm.ge
      have hle : (ψ ⟨(invFun t).val, hU⟩).val ≤ n :=
        not_lt.1 fun hgt' ↦ (lt_irrefl m) (hφm ▸ (h_iff_gt _ hW hU).2 hgt')
      have h2 : ψ ⟨(invFun t).val, hU⟩ = ⟨n, K.Ioo_subset hn⟩ := Subtype.ext (le_antisymm hle hge)
      exact (congrArg Subtype.val (ψ.symm_apply_apply ⟨(invFun t).val, hU⟩)).symm.trans
        (congrArg (fun z : K.set ↦ (ψ.symm z).val) h2)
    rw [ContinuousAt, tendsto_nhds]
    intro O hOo hOmem
    have hO_I : IsOpen ((Subtype.val ∘ φ.symm) ⁻¹' O : Set I.set) :=
      hOo.preimage (continuous_subtypeVal.comp φ.symm.continuous)
    have hO_K : IsOpen ((Subtype.val ∘ ψ.symm) ⁻¹' O : Set K.set) :=
      hOo.preimage (continuous_subtypeVal.comp ψ.symm.continuous)
    rw [isOpen_induced_iff] at hO_I hO_K
    obtain ⟨O₁, hO₁o, hO₁eq⟩ := hO_I
    obtain ⟨O₂, hO₂o, hO₂eq⟩ := hO_K
    have hmO₁ : m ∈ O₁ := by
      have : (⟨m, I.Ioo_subset hm⟩ : I.set) ∈ Subtype.val ⁻¹' O₁ := by
        rw [hO₁eq]; change (φ.symm ⟨m, I.Ioo_subset hm⟩).val ∈ O; rw [← hinv_m]; exact hOmem
      exact this
    have hnO₂ : n ∈ O₂ := by
      have : (⟨n, K.Ioo_subset hn⟩ : K.set) ∈ Subtype.val ⁻¹' O₂ := by
        rw [hO₂eq]; change (ψ.symm ⟨n, K.Ioo_subset hn⟩).val ∈ O; rw [← hinv_n]; exact hOmem
      exact this
    obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.isOpen_iff.1 hO₁o m hmO₁
    obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.isOpen_iff.1 hO₂o n hnO₂
    let ε := min ε₁ ε₂
    have hε : 0 < ε := lt_min hε₁ hε₂
    let N : Set I'.set := Subtype.val ⁻¹' Metric.ball m ε
    have hNo : IsOpen N := Metric.isOpen_ball.preimage continuous_subtypeVal
    filter_upwards [hNo.mem_nhds (by simp [N, heq, hε])] with s hs
    have hdist : |s.val - m| < ε := by simpa [N, Metric.mem_ball, Real.dist_eq] using hs
    by_cases hsm : s.val ≤ m
    · change (invFun s).val ∈ O
      rw [hinvL s hsm]
      have hsO₁ : s.val ∈ O₁ :=
        hball₁ (by rw [Metric.mem_ball, Real.dist_eq]; exact lt_of_lt_of_le hdist (min_le_left _ _))
      have : (⟨s.val, hbackL s.val s.property hsm⟩ : I.set) ∈ (Subtype.val ∘ φ.symm) ⁻¹' O := by
        rw [← hO₁eq]; exact hsO₁
      exact this
    · change (invFun s).val ∈ O
      rw [hinvR s hsm]
      have hsO₂ : s.val - (m - n) ∈ O₂ := hball₂ (by
        rw [Metric.mem_ball, Real.dist_eq]
        have : s.val - (m - n) - n = s.val - m := by ring
        rw [this]
        exact lt_of_lt_of_le hdist (min_le_right _ _))
      have : (⟨s.val - (m - n), hbackR s.val s.property (le_of_not_ge hsm)⟩ : K.set) ∈
          (Subtype.val ∘ ψ.symm) ⁻¹' O := by
        rw [← hO₂eq]; exact hsO₂
      exact this
  · let V : Set I'.set := Subtype.val ⁻¹' Ioi m
    have hVo : IsOpen V := isOpen_Ioi.preimage continuous_subtypeVal
    have hsub : ContinuousOn (fun s : I'.set ↦ (invFun s).val) V := by
      rw [continuousOn_iff_continuous_domRestrict]
      have hmap : Continuous (fun s : V ↦ (⟨s.val.val - (m - n),
          hbackR s.val.val s.val.property s.property.le⟩ : K.set)) :=
        ((continuous_subtypeVal.comp continuous_subtypeVal).sub continuous_const).subtype_mk _
      exact (continuous_subtypeVal.comp (ψ.symm.continuous.comp hmap)).congr fun s ↦
        (hinvR s.val (not_le.2 s.property)).symm
    exact hsub.continuousAt (hVo.mem_nhds hgt)

/-- Glues `W` (on the left of `m`) and `U` (on the right of `n`) along a single overlapping point
`φ.symm m = ψ.symm n`, preserving the strict linear order on both `W` and `U`. -/
private lemma glue_left_right {X : Type u} [TopologicalSpace X] {W U : Set X} {I K : IntervalSpec}
    (hWo : IsOpen W) (hUo : IsOpen U) (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set)
    {m n : ℝ} (hm : m ∈ Ioo I.a I.b) (hn : n ∈ Ioo K.a K.b)
    (hW_right : ∀ x (hxW : x ∈ W), m ≤ (φ ⟨x, hxW⟩).val →
      ∃ hxU : x ∈ U, n ≤ (ψ ⟨x, hxU⟩).val)
    (hU_left : ∀ x (hxU : x ∈ U), (ψ ⟨x, hxU⟩).val ≤ n →
      ∃ hxW : x ∈ W, (φ ⟨x, hxW⟩).val ≤ m)
    (h_iff_lt : ∀ x (hxW : x ∈ W) (hxU : x ∈ U),
      (φ ⟨x, hxW⟩).val < m ↔ (ψ ⟨x, hxU⟩).val < n)
    (h_iff_gt : ∀ x (hxW : x ∈ W) (hxU : x ∈ U),
      m < (φ ⟨x, hxW⟩).val ↔ n < (ψ ⟨x, hxU⟩).val)
    (hmono_WU : ∀ x y (hxW : x ∈ W) (hyW : y ∈ W) (hxU : x ∈ U) (hyU : y ∈ U),
      (φ ⟨x, hxW⟩).val < (φ ⟨y, hyW⟩).val ↔ (ψ ⟨x, hxU⟩).val < (ψ ⟨y, hyU⟩).val) :
    ∃ (I' : IntervalSpec) (Φ : (W ∪ U : Set X) ≃ₜ I'.set),
      (∀ (x y : W), (φ x).val < (φ y).val →
        (Φ ⟨x.val, Or.inl x.property⟩).val < (Φ ⟨y.val, Or.inl y.property⟩).val) ∧
      (∀ (x y : U), (ψ x).val < (ψ y).val →
        (Φ ⟨x.val, Or.inr x.property⟩).val < (Φ ⟨y.val, Or.inr y.property⟩).val) := by
  classical
  let shift := m - n
  let I' : IntervalSpec := ⟨I.a, K.b + shift, by linarith [hm.1, hn.2], I.incL, K.incR⟩
  have hmemL : ∀ t, t ∈ I.set → t ≤ m → t ∈ I'.set := fun t ht htm ↦ by
    have hIcc := I.subset_Icc ht
    rcases eq_or_lt_of_le hIcc.1 with rfl | hgt
    · exact I'.mem_left_iff.2 (I.mem_left_iff.1 ht)
    · exact I'.Ioo_subset ⟨hgt, by linarith [hn.2]⟩
  have hmemR : ∀ s, s ∈ K.set → n ≤ s → s + shift ∈ I'.set := fun s hs hns ↦ by
    have hIcc := K.subset_Icc hs
    rcases eq_or_lt_of_le hIcc.2 with rfl | hlt
    · have : K.b + shift = I'.b := rfl
      rw [this]; exact I'.mem_right_iff.2 (K.mem_right_iff.1 hs)
    · exact I'.Ioo_subset ⟨by linarith [hm.1], by linarith⟩
  have hbackL : ∀ t, t ∈ I'.set → t ≤ m → t ∈ I.set := fun t ht htm ↦ by
    have hIcc := I'.subset_Icc ht
    rcases eq_or_lt_of_le hIcc.1 with rfl | hgt
    · exact I.mem_left_iff.2 (I'.mem_left_iff.1 ht)
    · exact I.Ioo_subset ⟨hgt, by linarith [hm.2]⟩
  have hbackR : ∀ t, t ∈ I'.set → m ≤ t → t - shift ∈ K.set := fun t ht hmt ↦ by
    have hIcc := I'.subset_Icc ht
    rcases eq_or_lt_of_le hIcc.2 with htb | hlt
    · have : t - shift = K.b := by linarith [show I'.b = K.b + shift from rfl]
      rw [this]; exact K.mem_right_iff.2 (I'.mem_right_iff.1 (htb ▸ ht))
    · exact K.Ioo_subset ⟨by linarith [hn.1], by linarith [show I'.b = K.b + shift from rfl]⟩
  have hmemU : ∀ x : (W ∪ U : Set X), ¬ (∃ hW : x.val ∈ W, (φ ⟨x.val, hW⟩).val ≤ m) →
      x.val ∈ U := fun x hnot ↦ by
    rcases x.property with hxW | hxU
    · exact (hW_right x.val hxW (not_le.1 fun hle ↦ hnot ⟨hxW, hle⟩).le).1
    · exact hxU
  have hge_n : ∀ (x : (W ∪ U : Set X))
      (hnot : ¬ (∃ hW : x.val ∈ W, (φ ⟨x.val, hW⟩).val ≤ m)),
      n < (ψ ⟨x.val, hmemU x hnot⟩).val := fun x hnot ↦ by
    by_contra hle; push Not at hle
    obtain ⟨hxW, hφx⟩ := hU_left x.val (hmemU x hnot) hle
    exact hnot ⟨hxW, hφx⟩
  let toFun : (W ∪ U : Set X) → I'.set := fun x ↦
    if h : ∃ hW : x.val ∈ W, (φ ⟨x.val, hW⟩).val ≤ m then
      ⟨(φ ⟨x.val, h.1⟩).val, hmemL _ (φ _).property h.2⟩
    else
      ⟨(ψ ⟨x.val, hmemU x h⟩).val + shift, hmemR _ (ψ _).property (hge_n x h).le⟩
  let invFun : I'.set → (W ∪ U : Set X) := fun t ↦
    if h : t.val ≤ m then
      ⟨(φ.symm ⟨t.val, hbackL t.val t.property h⟩).val, Or.inl (φ.symm _).property⟩
    else
      ⟨(ψ.symm ⟨t.val - shift, hbackR t.val t.property (le_of_not_ge h)⟩).val,
        Or.inr (ψ.symm _).property⟩
  have htoFun_W_le : ∀ x (hxW : x ∈ W), (φ ⟨x, hxW⟩).val ≤ m →
      (toFun ⟨x, Or.inl hxW⟩).val = (φ ⟨x, hxW⟩).val := fun x hxW hle ↦ by
    simp only [toFun, dite_eq_left (⟨hxW, hle⟩ : ∃ hW : x ∈ W, (φ ⟨x, hW⟩).val ≤ m)]
  have htoFun_U_ge : ∀ x (hxU : x ∈ U), n ≤ (ψ ⟨x, hxU⟩).val →
      (toFun ⟨x, Or.inr hxU⟩).val = (ψ ⟨x, hxU⟩).val + shift := fun x hxU hge ↦ by
    by_cases h : ∃ hW : x ∈ W, (φ ⟨x, hW⟩).val ≤ m
    · simp only [toFun, dite_eq_left h]
      rcases eq_or_lt_of_le h.2 with heq | hlt
      · rcases eq_or_lt_of_le hge with heq' | hgt
        · linarith [show shift = m - n from rfl]
        · exact absurd ((h_iff_gt x h.1 hxU).2 hgt) (not_lt.2 heq.le)
      · exact absurd ((h_iff_lt x h.1 hxU).1 hlt) (not_lt.2 hge)
    · simp only [toFun, dite_eq_right h]
  have hleft_inv : Function.LeftInverse invFun toFun := fun x ↦ by
    apply Subtype.ext
    by_cases h : ∃ hW : x.val ∈ W, (φ ⟨x.val, hW⟩).val ≤ m
    · have h1 : (toFun x).val = (φ ⟨x.val, h.1⟩).val := by simp only [toFun, dite_eq_left h]
      have hle : (toFun x).val ≤ m := h1 ▸ h.2
      simp only [invFun, dite_eq_left hle]
      have h2 : (⟨(toFun x).val, hbackL _ (toFun x).property hle⟩ : I.set) = φ ⟨x.val, h.1⟩ :=
        Subtype.ext h1
      rw [h2, φ.symm_apply_apply]
    · have hgt : n < (ψ ⟨x.val, hmemU x h⟩).val := hge_n x h
      have h1 : (toFun x).val = (ψ ⟨x.val, hmemU x h⟩).val + shift := by
        simp only [toFun, dite_eq_right h]
      have hnotle : ¬ (toFun x).val ≤ m := by linarith [show shift = m - n from rfl]
      simp only [invFun, dite_eq_right hnotle]
      have h2 : (⟨(toFun x).val - shift,
          hbackR _ (toFun x).property (le_of_not_ge hnotle)⟩ : K.set) =
          ψ ⟨x.val, hmemU x h⟩ := Subtype.ext (by linarith)
      rw [h2, ψ.symm_apply_apply]
  have hright_inv : Function.RightInverse invFun toFun := fun t ↦ by
    apply Subtype.ext
    by_cases h : t.val ≤ m
    · have hval : (invFun t).val = (φ.symm ⟨t.val, hbackL t.val t.property h⟩).val := by
        simp only [invFun, dite_eq_left h]
      have hW : (invFun t).val ∈ W := hval ▸ (φ.symm ⟨t.val, hbackL t.val t.property h⟩).property
      have hφ : (φ ⟨(invFun t).val, hW⟩).val = t.val := by
        have h1 : (⟨(invFun t).val, hW⟩ : W) = φ.symm ⟨t.val, hbackL t.val t.property h⟩ :=
          Subtype.ext hval
        rw [h1, φ.apply_symm_apply]
      have hcond : ∃ hW' : (invFun t).val ∈ W, (φ ⟨(invFun t).val, hW'⟩).val ≤ m :=
        ⟨hW, hφ.le.trans h⟩
      simp only [toFun, dite_eq_left hcond]
      exact hφ
    · have hval : (invFun t).val =
          (ψ.symm ⟨t.val - shift, hbackR t.val t.property (le_of_not_ge h)⟩).val := by
        simp only [invFun, dite_eq_right h]
      have hU : (invFun t).val ∈ U :=
        hval ▸ (ψ.symm ⟨t.val - shift, hbackR t.val t.property (le_of_not_ge h)⟩).property
      have hψ : (ψ ⟨(invFun t).val, hU⟩).val = t.val - shift := by
        have h1 : (⟨(invFun t).val, hU⟩ : U) =
            ψ.symm ⟨t.val - shift, hbackR t.val t.property (le_of_not_ge h)⟩ := Subtype.ext hval
        rw [h1, ψ.apply_symm_apply]
      have h2 := htoFun_U_ge (invFun t).val hU (by linarith [show shift = m - n from rfl])
      have h3 : (⟨(invFun t).val, Or.inr hU⟩ : (W ∪ U : Set X)) = invFun t := rfl
      rw [h3] at h2
      linarith
  have hcont_to : Continuous toFun :=
    glue_left_right_cont_to hWo hUo φ ψ hW_right hU_left toFun htoFun_W_le htoFun_U_ge
  have hcont_inv : Continuous invFun :=
    glue_left_right_cont_inv φ ψ hm hn hbackL hbackR hW_right h_iff_gt invFun
      (fun t h ↦ by simp only [invFun, dite_eq_left h])
      (fun t h ↦ by simp only [invFun, dite_eq_right h]; rfl)
  let Φ : (W ∪ U : Set X) ≃ₜ I'.set :=
    { toFun := toFun
      invFun := invFun
      left_inv := hleft_inv
      right_inv := hright_inv
      continuous_toFun := hcont_to
      continuous_invFun := hcont_inv }
  refine ⟨I', Φ, ?_, ?_⟩
  · intro x y hxy
    rcases le_or_gt (φ x).val m with hxle | hxgt
    · rw [show (Φ ⟨x.val, Or.inl x.property⟩).val = (φ x).val from
        htoFun_W_le x.val x.property hxle]
      rcases le_or_gt (φ y).val m with hyle | hygt
      · rw [show (Φ ⟨y.val, Or.inl y.property⟩).val = (φ y).val from
          htoFun_W_le y.val y.property hyle]
        exact hxy
      · obtain ⟨hyU, hyge⟩ := hW_right y.val y.property hygt.le
        have hygt' : n < (ψ ⟨y.val, hyU⟩).val := (h_iff_gt y.val y.property hyU).1 hygt
        have hval : (toFun ⟨y.val, Or.inl y.property⟩).val = (ψ ⟨y.val, hyU⟩).val + shift :=
          htoFun_U_ge y.val hyU hyge
        change (φ x).val < (toFun ⟨y.val, Or.inl y.property⟩).val
        rw [hval]
        linarith [show shift = m - n from rfl]
    · obtain ⟨hxU, hxge⟩ := hW_right x.val x.property hxgt.le
      obtain ⟨hyU, hyge⟩ := hW_right y.val y.property (hxgt.trans hxy).le
      have h1 : (toFun ⟨x.val, Or.inl x.property⟩).val = (ψ ⟨x.val, hxU⟩).val + shift :=
        htoFun_U_ge x.val hxU hxge
      have h2 : (toFun ⟨y.val, Or.inl y.property⟩).val = (ψ ⟨y.val, hyU⟩).val + shift :=
        htoFun_U_ge y.val hyU hyge
      have hlt := (hmono_WU x.val y.val x.property y.property hxU hyU).1 hxy
      change (toFun ⟨x.val, Or.inl x.property⟩).val < (toFun ⟨y.val, Or.inl y.property⟩).val
      rw [h1, h2]
      linarith
  · intro x y hxy
    rcases le_or_gt n (ψ x).val with hxge | hxlt
    · have h1 := htoFun_U_ge x.val x.property hxge
      have h2 := htoFun_U_ge y.val y.property (hxge.trans hxy.le)
      change (toFun ⟨x.val, Or.inr x.property⟩).val < (toFun ⟨y.val, Or.inr y.property⟩).val
      rw [h1, h2]
      linarith
    · obtain ⟨hxW, hxle⟩ := hU_left x.val x.property hxlt.le
      have hxlt' : (φ ⟨x.val, hxW⟩).val < m := (h_iff_lt x.val hxW x.property).2 hxlt
      have h1 : (toFun ⟨x.val, Or.inr x.property⟩).val = (φ ⟨x.val, hxW⟩).val :=
        htoFun_W_le x.val hxW hxle
      rcases le_or_gt n (ψ y).val with hyge | hylt
      · have h2 := htoFun_U_ge y.val y.property hyge
        change (toFun ⟨x.val, Or.inr x.property⟩).val < (toFun ⟨y.val, Or.inr y.property⟩).val
        rw [h1, h2]
        linarith [show shift = m - n from rfl]
      · obtain ⟨hyW, hyle⟩ := hU_left y.val y.property hylt.le
        have h2 : (toFun ⟨y.val, Or.inr y.property⟩).val = (φ ⟨y.val, hyW⟩).val :=
          htoFun_W_le y.val hyW hyle
        have hlt := (hmono_WU x.val y.val hxW hyW x.property y.property).2 hxy
        change (toFun ⟨x.val, Or.inr x.property⟩).val < (toFun ⟨y.val, Or.inr y.property⟩).val
        rw [h1, h2]
        exact hlt

/-- Left-side dichotomy for a single-component overlap with strictly increasing transition. -/
private lemma one_comp_left_dichotomy {X : Type u} [TopologicalSpace X] {W U : Set X}
    {I L : IntervalSpec} (φ : W ≃ₜ I.set) (χ : U ≃ₜ L.set)
    {C D : Set ℝ} {u v p q m n : ℝ}
    (hau : I.a ≤ u) (huv : u < v) (hvb : v ≤ I.b) (hIooC : Ioo u v ⊆ C)
    (hap : L.a ≤ p) (hpq : p < q) (hqb : q ≤ L.b) (hIooD : Ioo p q ⊆ D)
    (hCeq : overlapSet φ U = C) (hDeq : overlapSet χ W = D)
    (hmIoo : m ∈ Ioo u v) (hnIoo : n ∈ Ioo p q)
    (hLeftOr : u = I.a ∨ p = L.a)
    (hLeftEq : ∀ hu : u ∈ I.set, ∀ hp : p ∈ L.set,
      u = I.a ∧ p = L.a ∧ (φ.symm ⟨u, hu⟩).val = (χ.symm ⟨p, hp⟩).val)
    (h_iff_gt : ∀ x (hxW : x ∈ W) (hxU : x ∈ U),
      m < (φ ⟨x, hxW⟩).val ↔ n < (χ ⟨x, hxU⟩).val) :
    (∀ x (hxU : x ∈ U), (χ ⟨x, hxU⟩).val ≤ n → ∃ hxW : x ∈ W, (φ ⟨x, hxW⟩).val ≤ m) ∨
    (∀ x (hxW : x ∈ W), (φ ⟨x, hxW⟩).val ≤ m → ∃ hxU : x ∈ U, (χ ⟨x, hxU⟩).val ≤ n) := by
  have hD_left : ∀ s ∈ L.set, s ≤ n → (p = L.a ∧ (L.a ∈ L.set → I.a ∈ I.set)) → s ∈ D := by
    intro s hsL hsn ⟨hpL, hinc⟩
    rcases eq_or_lt_of_le (L.subset_Icc hsL).1 with rfl | hgt
    · have hpL' : p ∈ L.set := hpL.symm ▸ hsL
      have huI : u ∈ I.set := by
        by_cases hu' : u ∈ I.set
        · exact hu'
        · exfalso
          rcases eq_or_lt_of_le hau with hu_eq | hgt'
          · exact hu' (hu_eq ▸ hinc hsL)
          · exact hu' (I.Ioo_subset ⟨hgt', lt_of_lt_of_le huv hvb⟩)
      have heq := (hLeftEq huI hpL').2.2
      have hW : (χ.symm ⟨L.a, hsL⟩).val ∈ W := by
        have : (χ.symm ⟨L.a, hsL⟩).val = (φ.symm ⟨u, huI⟩).val := by
          have h1 : (⟨L.a, hsL⟩ : L.set) = ⟨p, hpL'⟩ := Subtype.ext hpL.symm
          rw [h1, ← heq]
        exact this ▸ (φ.symm ⟨u, huI⟩).property
      rw [← hDeq]; exact ⟨hsL, hW⟩
    · exact hIooD ⟨by linarith, lt_of_le_of_lt hsn hnIoo.2⟩
  have hC_left : ∀ t ∈ I.set, t ≤ m → (u = I.a ∧ (I.a ∈ I.set → L.a ∈ L.set)) → t ∈ C := by
    intro t htI htm ⟨huI, hinc⟩
    rcases eq_or_lt_of_le (I.subset_Icc htI).1 with rfl | hgt
    · have huI' : u ∈ I.set := huI.symm ▸ htI
      have hpL : p ∈ L.set := by
        by_cases hp' : p ∈ L.set
        · exact hp'
        · exfalso
          rcases eq_or_lt_of_le hap with hp_eq | hgt'
          · exact hp' (hp_eq ▸ hinc htI)
          · exact hp' (L.Ioo_subset ⟨hgt', lt_of_lt_of_le hpq hqb⟩)
      have heq := (hLeftEq huI' hpL).2.2
      have hU : (φ.symm ⟨I.a, htI⟩).val ∈ U := by
        have : (φ.symm ⟨I.a, htI⟩).val = (χ.symm ⟨p, hpL⟩).val := by
          have h1 : (⟨I.a, htI⟩ : I.set) = ⟨u, huI'⟩ := Subtype.ext huI.symm
          rw [h1, heq]
        exact this ▸ (χ.symm ⟨p, hpL⟩).property
      rw [← hCeq]; exact ⟨htI, hU⟩
    · exact hIooC ⟨by linarith, lt_of_le_of_lt htm hmIoo.2⟩
  by_cases h1 : p = L.a ∧ (L.a ∈ L.set → I.a ∈ I.set)
  · left
    intro x hxU hle
    have hxD : (χ ⟨x, hxU⟩).val ∈ overlapSet χ W := hDeq ▸ hD_left _ (χ _).property hle h1
    have hxW : x ∈ W := by
      have hsub : (χ.symm (χ ⟨x, hxU⟩)).val = x := congrArg Subtype.val (χ.symm_apply_apply _)
      exact hsub ▸ hxD.2
    exact ⟨hxW, not_lt.1 fun hgt ↦ (not_lt.2 hle) ((h_iff_gt x hxW hxU).1 hgt)⟩
  · right
    have h2 : u = I.a ∧ (I.a ∈ I.set → L.a ∈ L.set) := by
      by_cases hp : p = L.a
      · have hLa : L.a ∈ L.set ∧ I.a ∉ I.set := by
          by_contra hc; apply h1; exact ⟨hp, fun hLa ↦ by by_contra hIa; exact hc ⟨hLa, hIa⟩⟩
        refine ⟨?_, fun hIa ↦ absurd hIa hLa.2⟩
        by_contra hu
        have huI : u ∈ I.set :=
          I.Ioo_subset ⟨lt_of_le_of_ne hau (Ne.symm hu), lt_of_lt_of_le huv hvb⟩
        exact hu (hLeftEq huI (hp.symm ▸ hLa.1)).1
      · have hu : u = I.a := hLeftOr.resolve_right hp
        refine ⟨hu, fun hIa ↦ ?_⟩
        exfalso
        have hpL : p ∈ L.set :=
          L.Ioo_subset ⟨lt_of_le_of_ne hap (Ne.symm hp), lt_of_lt_of_le hpq hqb⟩
        exact hp (hLeftEq (hu.symm ▸ hIa) hpL).2.1
    intro x hxW hle
    have hxC : (φ ⟨x, hxW⟩).val ∈ overlapSet φ U := hCeq ▸ hC_left _ (φ _).property hle h2
    have hxU : x ∈ U := by
      have hsub : (φ.symm (φ ⟨x, hxW⟩)).val = x := congrArg Subtype.val (φ.symm_apply_apply _)
      exact hsub ▸ hxC.2
    exact ⟨hxU, not_lt.1 fun hgt ↦ (not_lt.2 hle) ((h_iff_gt x hxW hxU).2 hgt)⟩

/-- Right-side dichotomy for a single-component overlap with strictly increasing transition. -/
private lemma one_comp_right_dichotomy {X : Type u} [TopologicalSpace X] {W U : Set X}
    {I L : IntervalSpec} (φ : W ≃ₜ I.set) (χ : U ≃ₜ L.set)
    {C D : Set ℝ} {u v p q m n : ℝ}
    (hau : I.a ≤ u) (huv : u < v) (hvb : v ≤ I.b) (hIooC : Ioo u v ⊆ C)
    (hap : L.a ≤ p) (hpq : p < q) (hqb : q ≤ L.b) (hIooD : Ioo p q ⊆ D)
    (hCeq : overlapSet φ U = C) (hDeq : overlapSet χ W = D)
    (hmIoo : m ∈ Ioo u v) (hnIoo : n ∈ Ioo p q)
    (hRightOr : v = I.b ∨ q = L.b)
    (hRightEq : ∀ hv : v ∈ I.set, ∀ hq : q ∈ L.set,
      v = I.b ∧ q = L.b ∧ (φ.symm ⟨v, hv⟩).val = (χ.symm ⟨q, hq⟩).val)
    (h_iff_lt : ∀ x (hxW : x ∈ W) (hxU : x ∈ U),
      (φ ⟨x, hxW⟩).val < m ↔ (χ ⟨x, hxU⟩).val < n) :
    (∀ x (hxU : x ∈ U), n ≤ (χ ⟨x, hxU⟩).val → ∃ hxW : x ∈ W, m ≤ (φ ⟨x, hxW⟩).val) ∨
    (∀ x (hxW : x ∈ W), m ≤ (φ ⟨x, hxW⟩).val → ∃ hxU : x ∈ U, n ≤ (χ ⟨x, hxU⟩).val) := by
  have hD_right : ∀ s ∈ L.set, n ≤ s → (q = L.b ∧ (L.b ∈ L.set → I.b ∈ I.set)) → s ∈ D := by
    intro s hsL hns ⟨hqL, hinc⟩
    rcases eq_or_lt_of_le (L.subset_Icc hsL).2 with rfl | hlt
    · have hqL' : q ∈ L.set := hqL.symm ▸ hsL
      have hvI : v ∈ I.set := by
        by_cases hv' : v ∈ I.set
        · exact hv'
        · exfalso
          rcases eq_or_lt_of_le hvb with hv_eq | hlt'
          · exact hv' (hv_eq.symm ▸ hinc hsL)
          · exact hv' (I.Ioo_subset ⟨lt_of_le_of_lt hau huv, hlt'⟩)
      have heq := (hRightEq hvI hqL').2.2
      have hW : (χ.symm ⟨L.b, hsL⟩).val ∈ W := by
        have : (χ.symm ⟨L.b, hsL⟩).val = (φ.symm ⟨v, hvI⟩).val := by
          have h1 : (⟨L.b, hsL⟩ : L.set) = ⟨q, hqL'⟩ := Subtype.ext hqL.symm
          rw [h1, ← heq]
        exact this ▸ (φ.symm ⟨v, hvI⟩).property
      rw [← hDeq]; exact ⟨hsL, hW⟩
    · exact hIooD ⟨lt_of_lt_of_le hnIoo.1 hns, by linarith⟩
  have hC_right : ∀ t ∈ I.set, m ≤ t → (v = I.b ∧ (I.b ∈ I.set → L.b ∈ L.set)) → t ∈ C := by
    intro t htI hmt ⟨hvI, hinc⟩
    rcases eq_or_lt_of_le (I.subset_Icc htI).2 with rfl | hlt
    · have hvI' : v ∈ I.set := hvI.symm ▸ htI
      have hqL : q ∈ L.set := by
        by_cases hq' : q ∈ L.set
        · exact hq'
        · exfalso
          rcases eq_or_lt_of_le hqb with hq_eq | hlt'
          · exact hq' (hq_eq.symm ▸ hinc htI)
          · exact hq' (L.Ioo_subset ⟨lt_of_le_of_lt hap hpq, hlt'⟩)
      have heq := (hRightEq hvI' hqL).2.2
      have hU : (φ.symm ⟨I.b, htI⟩).val ∈ U := by
        have : (φ.symm ⟨I.b, htI⟩).val = (χ.symm ⟨q, hqL⟩).val := by
          have h1 : (⟨I.b, htI⟩ : I.set) = ⟨v, hvI'⟩ := Subtype.ext hvI.symm
          rw [h1, heq]
        exact this ▸ (χ.symm ⟨q, hqL⟩).property
      rw [← hCeq]; exact ⟨htI, hU⟩
    · exact hIooC ⟨lt_of_lt_of_le hmIoo.1 hmt, by linarith⟩
  by_cases h1 : q = L.b ∧ (L.b ∈ L.set → I.b ∈ I.set)
  · left
    intro x hxU hge
    have hxD : (χ ⟨x, hxU⟩).val ∈ overlapSet χ W := hDeq ▸ hD_right _ (χ _).property hge h1
    have hxW : x ∈ W := by
      have hsub : (χ.symm (χ ⟨x, hxU⟩)).val = x := congrArg Subtype.val (χ.symm_apply_apply _)
      exact hsub ▸ hxD.2
    exact ⟨hxW, not_lt.1 fun hlt ↦ (not_lt.2 hge) ((h_iff_lt x hxW hxU).1 hlt)⟩
  · right
    have h2 : v = I.b ∧ (I.b ∈ I.set → L.b ∈ L.set) := by
      by_cases hq : q = L.b
      · have hLb : L.b ∈ L.set ∧ I.b ∉ I.set := by
          by_contra hc; apply h1; exact ⟨hq, fun hLb ↦ by by_contra hIb; exact hc ⟨hLb, hIb⟩⟩
        refine ⟨?_, fun hIb ↦ absurd hIb hLb.2⟩
        by_contra hv
        have hvI : v ∈ I.set := I.Ioo_subset ⟨lt_of_le_of_lt hau huv, lt_of_le_of_ne hvb hv⟩
        exact hv (hRightEq hvI (hq.symm ▸ hLb.1)).1
      · have hv : v = I.b := hRightOr.resolve_right hq
        refine ⟨hv, fun hIb ↦ ?_⟩
        exfalso
        have hqL : q ∈ L.set := L.Ioo_subset ⟨lt_of_le_of_lt hap hpq, lt_of_le_of_ne hqb hq⟩
        exact hq (hRightEq (hv.symm ▸ hIb) hqL).2.1
    intro x hxW hge
    have hxC : (φ ⟨x, hxW⟩).val ∈ overlapSet φ U := hCeq ▸ hC_right _ (φ _).property hge h2
    have hxU : x ∈ U := by
      have hsub : (φ.symm (φ ⟨x, hxW⟩)).val = x := congrArg Subtype.val (φ.symm_apply_apply _)
      exact hsub ▸ hxC.2
    exact ⟨hxU, not_lt.1 fun hlt ↦ (not_lt.2 hge) ((h_iff_lt x hxW hxU).2 hlt)⟩

/-- Glues two overlapping interval charts when their overlap has a single connected component,
preserving the strict linear order on `W`. -/
private lemma glue_one_component {X : Type u} [TopologicalSpace X] [T2Space X]
    {W U : Set X} {I K : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U)
    (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set) {t₀ : ℝ} (ht₀ : t₀ ∈ overlapSet φ U)
    (hone : overlapSet φ U = intervalComp (overlapSet φ U) t₀) :
    ∃ (I' : IntervalSpec) (Φ : (W ∪ U : Set X) ≃ₜ I'.set),
      ∀ (x y : W), (φ x).val < (φ y).val →
        (Φ ⟨x.val, Or.inl x.property⟩).val < (Φ ⟨y.val, Or.inl y.property⟩).val := by
  -- Reduce to the case where the transition map is strictly increasing on `Ioo u v`.
  suffices hmono_case : ∀ (L : IntervalSpec) (χ : U ≃ₜ L.set)
      (hmono : StrictMonoOn
        (fun t ↦ if ht : t ∈ Ioo (sInf (intervalComp (overlapSet φ U) t₀))
            (sSup (intervalComp (overlapSet φ U) t₀)) then
          (χ ⟨(φ.symm ⟨t, (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
            ht₀).2.2.2.1 ht |>.1.1⟩).val,
            (intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ)
            ht₀).2.2.2.1 ht |>.1.2⟩).val else 0)
        (Ioo (sInf (intervalComp (overlapSet φ U) t₀))
          (sSup (intervalComp (overlapSet φ U) t₀)))),
      ∃ (I' : IntervalSpec) (Φ : (W ∪ U : Set X) ≃ₜ I'.set),
        ∀ (x y : W), (φ x).val < (φ y).val →
          (Φ ⟨x.val, Or.inl x.property⟩).val < (Φ ⟨y.val, Or.inl y.property⟩).val by
    rcases overlap_comp_mono_or_anti hUo φ ψ ht₀ with hmono | hanti
    · exact hmono_case K ψ hmono
    · refine hmono_case K.neg (ψ.trans K.negHomeo) fun t₁ ht₁ t₂ ht₂ hlt ↦ ?_
      simp only [dite_eq_left ht₁, dite_eq_left ht₂]
      have ha := hanti ht₁ ht₂ hlt
      simp only [dite_eq_left ht₁, dite_eq_left ht₂] at ha
      change -(ψ _).val < -(ψ _).val
      linarith
  intro L χ hmonoIoo
  let C := intervalComp (overlapSet φ U) t₀
  let u := sInf C; let v := sSup C
  let s₀ := (χ ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩).val
  let D := intervalComp (overlapSet χ W) s₀
  let p := sInf D; let q := sSup D
  have hbC := intervalComp_bounds I (overlapSet_subset φ U) (isOpen_overlapSet hUo φ) ht₀
  have hs₀ : s₀ ∈ overlapSet χ W := by
    refine ⟨(χ _).property, ?_⟩
    have hsub : χ.symm ⟨s₀, (χ _).property⟩ = ⟨(φ.symm ⟨t₀, ht₀.1⟩).val, ht₀.2⟩ :=
      χ.symm_apply_apply _
    rw [hsub]; exact (φ.symm ⟨t₀, ht₀.1⟩).property
  have hbD := intervalComp_bounds L (overlapSet_subset χ W) (isOpen_overlapSet hWo χ) hs₀
  have hbij := overlap_comp_bij hWo hUo φ χ ht₀
  have hend := overlap_comp_mono_endpoints hWo hUo φ χ ht₀ hmonoIoo
  have honeD : overlapSet χ W = D := by
    ext s
    constructor
    · rintro ⟨hsL, hsW⟩
      have htOW : (φ ⟨(χ.symm ⟨s, hsL⟩).val, hsW⟩).val ∈ overlapSet φ U := by
        refine ⟨(φ _).property, ?_⟩
        have h1 : (φ.symm (φ ⟨(χ.symm ⟨s, hsL⟩).val, hsW⟩)).val = (χ.symm ⟨s, hsL⟩).val :=
          congrArg Subtype.val (φ.symm_apply_apply _)
        exact h1.symm ▸ (χ.symm ⟨s, hsL⟩).property
      have htC : (φ ⟨(χ.symm ⟨s, hsL⟩).val, hsW⟩).val ∈ C := by
        dsimp only [C]; rwa [← hone]
      have hmemD := (hbij.1 _ htC).2.2
      have h2 : (χ ⟨(φ.symm ⟨(φ ⟨(χ.symm ⟨s, hsL⟩).val, hsW⟩).val, htC.1.1⟩).val,
          htC.1.2⟩).val = s := by
        have h3 : (φ.symm (φ ⟨(χ.symm ⟨s, hsL⟩).val, hsW⟩)).val = (χ.symm ⟨s, hsL⟩).val :=
          congrArg Subtype.val (φ.symm_apply_apply _)
        have h4 : (⟨(φ.symm ⟨(φ ⟨(χ.symm ⟨s, hsL⟩).val, hsW⟩).val, htC.1.1⟩).val,
            htC.1.2⟩ : U) = χ.symm ⟨s, hsL⟩ := Subtype.ext h3
        rw [h4, χ.apply_symm_apply]
      exact h2 ▸ hmemD
    · exact fun h ↦ h.1
  let m := (u + v) / 2
  have hmIoo : m ∈ Ioo u v := ⟨by dsimp [m]; linarith [hbC.2.1],
    by dsimp [m]; linarith [hbC.2.1]⟩
  have hmC : m ∈ C := hbC.2.2.2.1 hmIoo
  have hmI : m ∈ Ioo I.a I.b := ⟨by linarith [hbC.1, hmIoo.1], by linarith [hmIoo.2, hbC.2.2.1]⟩
  let n := (χ ⟨(φ.symm ⟨m, hmC.1.1⟩).val, hmC.1.2⟩).val
  have hnD : n ∈ D := (hbij.1 m hmC).2.2
  have hnIoo : n ∈ Ioo p q := by
    have hL : (u + m) / 2 ∈ Ioo u v := ⟨by linarith [hmIoo.1], by linarith [hmIoo.1, hmIoo.2]⟩
    have hR : (m + v) / 2 ∈ Ioo u v := ⟨by linarith [hmIoo.1, hmIoo.2], by linarith [hmIoo.2]⟩
    have h1 := hend.1 ((u + m) / 2) m (hbC.2.2.2.1 hL) hmC (by linarith [hmIoo.1])
    have h2 := hend.1 m ((m + v) / 2) hmC (hbC.2.2.2.1 hR) (by linarith [hmIoo.2])
    exact ⟨lt_of_le_of_lt (hbD.2.2.2.2.1 (hbij.1 _ (hbC.2.2.2.1 hL)).2.2).1 h1,
      lt_of_lt_of_le h2 (hbD.2.2.2.2.1 (hbij.1 _ (hbC.2.2.2.1 hR)).2.2).2⟩
  have hnL : n ∈ Ioo L.a L.b := ⟨by linarith [hbD.1, hnIoo.1], by linarith [hnIoo.2, hbD.2.2.1]⟩
  -- Strict monotonicity on `W ∩ U`.
  have hmono_WU : ∀ x y (hxW : x ∈ W) (hyW : y ∈ W) (hxU : x ∈ U) (hyU : y ∈ U),
      (φ ⟨x, hxW⟩).val < (φ ⟨y, hyW⟩).val ↔ (χ ⟨x, hxU⟩).val < (χ ⟨y, hyU⟩).val := by
    intro x y hxW hyW hxU hyU
    have hxC : (φ ⟨x, hxW⟩).val ∈ C := by
      dsimp only [C]; rw [← hone]
      exact ⟨(φ ⟨x, hxW⟩).property, by
        have : (φ.symm (φ ⟨x, hxW⟩)).val = x := congrArg Subtype.val (φ.symm_apply_apply _)
        exact this.symm ▸ hxU⟩
    have hyC : (φ ⟨y, hyW⟩).val ∈ C := by
      dsimp only [C]; rw [← hone]
      exact ⟨(φ ⟨y, hyW⟩).property, by
        have : (φ.symm (φ ⟨y, hyW⟩)).val = y := congrArg Subtype.val (φ.symm_apply_apply _)
        exact this.symm ▸ hyU⟩
    have hxEq : (χ ⟨(φ.symm ⟨(φ ⟨x, hxW⟩).val, hxC.1.1⟩).val, hxC.1.2⟩).val =
        (χ ⟨x, hxU⟩).val :=
      congrArg (fun z : U ↦ (χ z).val)
        (Subtype.ext (congrArg (Subtype.val : W → X) (φ.symm_apply_apply ⟨x, hxW⟩)))
    have hyEq : (χ ⟨(φ.symm ⟨(φ ⟨y, hyW⟩).val, hyC.1.1⟩).val, hyC.1.2⟩).val =
        (χ ⟨y, hyU⟩).val :=
      congrArg (fun z : U ↦ (χ z).val)
        (Subtype.ext (congrArg (Subtype.val : W → X) (φ.symm_apply_apply ⟨y, hyW⟩)))
    constructor
    · intro hlt
      exact hxEq ▸ hyEq ▸ hend.1 _ _ hxC hyC hlt
    · intro hlt
      by_contra hge
      push Not at hge
      rcases eq_or_lt_of_le hge with heq | hgt
      · have hxy : x = y :=
          congrArg (Subtype.val : W → X) (φ.injective (Subtype.ext heq)).symm
        subst hxy
        exact lt_irrefl _ hlt
      · have hgt' := hend.1 _ _ hyC hxC hgt
        rw [hxEq, hyEq] at hgt'
        linarith
  have hx₀W : (φ.symm ⟨m, hmC.1.1⟩).val ∈ W := (φ.symm _).property
  have hx₀U : (φ.symm ⟨m, hmC.1.1⟩).val ∈ U := hmC.1.2
  have hx₀_φ : (φ ⟨(φ.symm ⟨m, hmC.1.1⟩).val, hx₀W⟩).val = m := by
    have : (⟨(φ.symm ⟨m, hmC.1.1⟩).val, hx₀W⟩ : W) = φ.symm ⟨m, hmC.1.1⟩ := rfl
    rw [this, φ.apply_symm_apply]
  have hx₀_χ : (χ ⟨(φ.symm ⟨m, hmC.1.1⟩).val, hx₀U⟩).val = n := rfl
  have h_iff_lt : ∀ x (hxW : x ∈ W) (hxU : x ∈ U),
      (φ ⟨x, hxW⟩).val < m ↔ (χ ⟨x, hxU⟩).val < n := fun x hxW hxU ↦ by
    simpa [hx₀_φ, hx₀_χ] using hmono_WU x (φ.symm ⟨m, hmC.1.1⟩).val hxW hx₀W hxU hx₀U
  have h_iff_gt : ∀ x (hxW : x ∈ W) (hxU : x ∈ U),
      m < (φ ⟨x, hxW⟩).val ↔ n < (χ ⟨x, hxU⟩).val := fun x hxW hxU ↦ by
    simpa [hx₀_φ, hx₀_χ] using hmono_WU (φ.symm ⟨m, hmC.1.1⟩).val x hx₀W hxW hx₀U hxU
  -- Left and right dichotomies from the Hausdorff endpoint conditions.
  have hLeft := one_comp_left_dichotomy φ χ hbC.1 hbC.2.1 hbC.2.2.1 hbC.2.2.2.1
    hbD.1 hbD.2.1 hbD.2.2.1 hbD.2.2.2.1 hone honeD hmIoo hnIoo hend.2.1 hend.2.2.1 h_iff_gt
  have hRight := one_comp_right_dichotomy φ χ hbC.1 hbC.2.1 hbC.2.2.1 hbC.2.2.2.1
    hbD.1 hbD.2.1 hbD.2.2.1 hbD.2.2.2.1 hone honeD hmIoo hnIoo hend.2.2.2.1 hend.2.2.2.2 h_iff_lt
  -- Four cases: `U ⊆ W`, `W ⊆ U`, `W` left + `U` right, `U` left + `W` right.
  rcases hLeft with hUL | hWL <;> rcases hRight with hUR | hWR
  · -- `U ⊆ W`
    have hUW : W ∪ U = W := union_eq_left.2 fun x hxU ↦ by
      rcases le_total (χ ⟨x, hxU⟩).val n with hle | hge
      · exact (hUL x hxU hle).1
      · exact (hUR x hxU hge).1
    exact ⟨I, (Homeomorph.setCongr hUW).trans φ, fun x y hxy ↦ hxy⟩
  · -- `W` left, `U` right
    obtain ⟨I', Φ, hordW, _⟩ :=
      glue_left_right hWo hUo φ χ hmI hnL hWR hUL h_iff_lt h_iff_gt hmono_WU
    exact ⟨I', Φ, hordW⟩
  · -- `U` left, `W` right
    obtain ⟨I', Φ', _, hordW⟩ :=
      glue_left_right hUo hWo χ φ hnL hmI hUR hWL
        (fun x hxU hxW ↦ (h_iff_lt x hxW hxU).symm)
        (fun x hxU hxW ↦ (h_iff_gt x hxW hxU).symm)
        (fun x y hxU hyU hxW hyW ↦ (hmono_WU x y hxW hyW hxU hyU).symm)
    exact ⟨I', (Homeomorph.setCongr (union_comm W U)).trans Φ', fun x y hxy ↦ hordW x y hxy⟩
  · -- `W ⊆ U`
    have hWU : W ∪ U = U := union_eq_right.2 fun x hxW ↦ by
      rcases le_total (φ ⟨x, hxW⟩).val m with hle | hge
      · exact (hWL x hxW hle).1
      · exact (hWR x hxW hge).1
    refine ⟨L, (Homeomorph.setCongr hWU).trans χ, fun x y hxy ↦ ?_⟩
    have hxU : x.val ∈ U := by rw [← hWU]; exact Or.inl x.property
    have hyU : y.val ∈ U := by rw [← hWU]; exact Or.inl y.property
    exact (hmono_WU x.val y.val x.property y.property hxU hyU).1 hxy

end OneComponentGlue

/-! ### Countable chart cover, inductive gluing, and 1-manifold classification -/

section InductiveChain

/-- A second-countable nonempty space locally modelled on `[0, ∞)` admits a countable cover by
open interval charts `U n ≃ₜ (K n).set`. -/
private lemma exists_countable_interval_cover {X : Type u} [TopologicalSpace X]
    [SecondCountableTopology X] [Nonempty X] (hch : LocalModels.Charts X (Set.Ici (0 : ℝ))) :
    ∃ (U : ℕ → Set X) (K : ℕ → IntervalSpec),
      (∀ n, IsOpen (U n)) ∧
      (∀ n, Nonempty ((U n : Set X) ≃ₜ (K n).set)) ∧
      ⋃ n, U n = univ := by
  have hex : ∀ x : X, ∃ (V : Set X) (J : IntervalSpec),
      IsOpen V ∧ x ∈ V ∧ Nonempty ((V : Set X) ≃ₜ J.set) := by
    intro x
    obtain ⟨e, hx⟩ := hch.out x
    have htarg : IsOpen e.target := e.open_target
    rw [isOpen_induced_iff] at htarg
    obtain ⟨T, hTo, hTeq⟩ := htarg
    have htxT : (e x).val ∈ T := by
      have : e x ∈ Subtype.val ⁻¹' T := by rw [hTeq]; exact e.map_source hx
      exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hTo (e x).val htxT
    have hbuild : ∀ (J : IntervalSpec), J.set ⊆ Ici (0 : ℝ) → (e x).val ∈ J.set →
        (∀ s ∈ J.set, |s - (e x).val| < ε) →
        IsOpen (Subtype.val ⁻¹' J.set : Set (Ici (0 : ℝ))) →
        ∃ (V : Set X) (J' : IntervalSpec),
          IsOpen V ∧ x ∈ V ∧ Nonempty ((V : Set X) ≃ₜ J'.set) := by
      intro J hJsub hxJ hJball hJo
      let S : Set (Ici (0 : ℝ)) := Subtype.val ⁻¹' J.set
      have hSsub : S ⊆ e.target := fun s hs ↦ by
        rw [← hTeq]
        exact hball (by rw [Metric.mem_ball, Real.dist_eq]; exact hJball s.val hs)
      let V : Set X := e.source ∩ e ⁻¹' S
      have hVo : IsOpen V := e.continuousOn.isOpen_inter_preimage e.open_source hJo
      have hxV : x ∈ V := ⟨hx, hxJ⟩
      let toF : V → J.set := fun z ↦ ⟨(e z.val).val, z.property.2⟩
      let invF : J.set → V := fun s ↦
        ⟨e.symm ⟨s.val, hJsub s.property⟩,
          e.map_target (hSsub (show (⟨s.val, hJsub s.property⟩ : Ici (0 : ℝ)) ∈ S from s.property)),
          by
            change (e (e.symm ⟨s.val, hJsub s.property⟩)).val ∈ J.set
            rw [e.right_inv (hSsub (show (⟨s.val, hJsub s.property⟩ : Ici (0 : ℝ)) ∈ S from
              s.property))]
            exact s.property⟩
      refine ⟨V, J, hVo, hxV, ⟨{
        toFun := toF
        invFun := invF
        left_inv := fun z ↦ Subtype.ext (e.left_inv z.property.1)
        right_inv := fun s ↦ Subtype.ext (by
          change (e (e.symm ⟨s.val, hJsub s.property⟩)).val = s.val
          rw [e.right_inv (hSsub (show (⟨s.val, hJsub s.property⟩ : Ici (0 : ℝ)) ∈ S from
            s.property))])
        continuous_toFun := by
          refine Continuous.subtype_mk ?_ _
          exact continuous_subtypeVal.comp
            (e.continuousOn.comp_continuous continuous_subtypeVal fun z ↦ z.property.1)
        continuous_invFun := by
          refine Continuous.subtype_mk ?_ _
          have h1 : Continuous (fun s : J.set ↦ (⟨s.val, hJsub s.property⟩ : Ici (0 : ℝ))) :=
            continuous_subtypeVal.subtype_mk _
          exact e.symm.continuousOn.comp_continuous h1 fun s ↦
            hSsub (show (⟨s.val, hJsub s.property⟩ : Ici (0 : ℝ)) ∈ S from s.property) }⟩⟩
    rcases eq_or_lt_of_le (e x).property with ht0 | htpos
    · let J : IntervalSpec := ⟨0, ε / 2, half_pos hε, true, false⟩
      refine hbuild J (fun s hs ↦ (J.subset_Icc hs).1)
        (by rw [← ht0]; exact J.mem_left_iff.2 rfl)
        (fun s hs ↦ by
          have hlt : s < ε / 2 := lt_of_le_of_ne (J.subset_Icc hs).2
            (fun h ↦ by
              have hmem : J.b ∈ J.set := by change ε / 2 ∈ J.set; exact h ▸ hs
              have hrb := J.mem_right_iff.1 hmem
              simp [J] at hrb)
          rw [← ht0, sub_zero, abs_of_nonneg (J.subset_Icc hs).1]; linarith)
        (by
          have heq : (Subtype.val ⁻¹' J.set : Set (Ici (0 : ℝ))) = Subtype.val ⁻¹' Iio (ε / 2) := by
            ext ⟨s, hs⟩
            change s ∈ J.set ↔ s < ε / 2
            have hs0 : (0 : ℝ) ≤ s := hs
            simp [J, IntervalSpec.set, hs0]
          rw [heq]; exact isOpen_Iio.preimage continuous_subtypeVal)
    · let r := min (ε / 2) ((e x).val / 2)
      have hr : 0 < r := lt_min (half_pos hε) (half_pos htpos)
      let J : IntervalSpec := ⟨(e x).val - r, (e x).val + r, by linarith, false, false⟩
      refine hbuild J
        (fun s hs ↦ by
          have h1 := (J.subset_Icc hs).1
          have h2 : r ≤ (e x).val / 2 := min_le_right _ _
          dsimp only [J] at h1
          exact show (0 : ℝ) ≤ s by linarith [htpos])
        (J.Ioo_subset ⟨by dsimp [J]; linarith, by dsimp [J]; linarith⟩)
        (fun s hs ↦ by
          have hIoo : s ∈ Ioo ((e x).val - r) ((e x).val + r) := by
            simpa [J, IntervalSpec.set] using hs
          have h1 : r ≤ ε / 2 := min_le_left _ _
          rw [abs_lt]; constructor <;> linarith [hIoo.1, hIoo.2])
        (by
          have heq : (Subtype.val ⁻¹' J.set : Set (Ici (0 : ℝ))) =
              Subtype.val ⁻¹' Ioo ((e x).val - r) ((e x).val + r) := by
            ext ⟨s, hs⟩; simp [J, IntervalSpec.set]
          rw [heq]; exact isOpen_Ioo.preimage continuous_subtypeVal)
  choose V J hVo hxV hVe using hex
  obtain ⟨s, hscount, hscov⟩ := isOpen_iUnion_countable V hVo
  have hcov_univ : ⋃ x ∈ s, V x = univ := by
    rw [hscov, iUnion_eq_univ_iff]
    exact fun x ↦ ⟨x, hxV x⟩
  have hsne : s.Nonempty := by
    obtain ⟨x⟩ := ‹Nonempty X›
    have hx : x ∈ ⋃ y ∈ s, V y := hcov_univ ▸ mem_univ x
    rw [mem_iUnion₂] at hx
    obtain ⟨y, hy, _⟩ := hx
    exact ⟨y, hy⟩
  obtain ⟨g, hg⟩ := hscount.exists_eq_range hsne
  refine ⟨fun n ↦ V (g n), fun n ↦ J (g n), fun n ↦ hVo (g n), fun n ↦ hVe (g n), ?_⟩
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  have hx : x ∈ ⋃ y ∈ s, V y := hcov_univ ▸ mem_univ x
  rw [mem_iUnion₂] at hx
  obtain ⟨y, hy, hxy⟩ := hx
  rw [hg] at hy
  obtain ⟨n, rfl⟩ := hy
  exact ⟨n, hxy⟩

/-- Gluing dichotomy: overlapping open interval charts either yield `X ≃ₜ Circle` or glue into a
larger interval chart preserving the strict linear order on `W`. -/
private lemma glue_or_circle {X : Type u} [TopologicalSpace X] [T2Space X] [PreconnectedSpace X]
    {W U : Set X} {I K : IntervalSpec} (hWo : IsOpen W) (hUo : IsOpen U)
    (φ : W ≃ₜ I.set) (ψ : U ≃ₜ K.set) (hne : (W ∩ U).Nonempty) :
    Nonempty (X ≃ₜ Circle) ∨
      ∃ (I' : IntervalSpec) (Φ : (W ∪ U : Set X) ≃ₜ I'.set),
        ∀ (x y : W), (φ x).val < (φ y).val →
          (Φ ⟨x.val, Or.inl x.property⟩).val < (Φ ⟨y.val, Or.inl y.property⟩).val := by
  obtain ⟨x₀, hx₀W, hx₀U⟩ := hne
  let t₀ := (φ ⟨x₀, hx₀W⟩).val
  have ht₀ : t₀ ∈ overlapSet φ U := ⟨(φ ⟨x₀, hx₀W⟩).property, by
    have : (φ.symm (φ ⟨x₀, hx₀W⟩)).val = x₀ := congrArg Subtype.val (φ.symm_apply_apply _)
    exact this.symm ▸ hx₀U⟩
  by_cases hone : overlapSet φ U = intervalComp (overlapSet φ U) t₀
  · exact Or.inr (glue_one_component hWo hUo φ ψ ht₀ hone)
  · left
    have hnot_sub : ¬ overlapSet φ U ⊆ intervalComp (overlapSet φ U) t₀ := fun hsub ↦
      hone (subset_antisymm hsub fun _ h ↦ h.1)
    rw [not_subset] at hnot_sub
    obtain ⟨t₁, ht₁, ht₁_not⟩ := hnot_sub
    have hcomp_ne : intervalComp (overlapSet φ U) t₀ ≠ intervalComp (overlapSet φ U) t₁ :=
      fun heq ↦ ht₁_not (heq ▸ ⟨ht₁, by simp [ht₁]⟩)
    exact circle_of_two_components hWo hUo φ ψ ht₀ ht₁ hcomp_ne

/-- A closed left endpoint of an open interval chart in a compatible chain is a global minimum. -/
private lemma chain_left_min {X : Type u} [TopologicalSpace X] [LinearOrder X]
    {W : ℕ → Set X} (hWo : ∀ k, IsOpen (W k)) (hWle : ∀ {k j}, k ≤ j → W k ⊆ W j)
    {I : ℕ → IntervalSpec} (φ : ∀ k, (W k : Set X) ≃ₜ (I k).set)
    (hmem : ∀ x : X, ∃ k, x ∈ W k)
    (hlt_iff : ∀ {k} {x y : X} (hx : x ∈ W k) (hy : y ∈ W k),
      x < y ↔ (φ k ⟨x, hx⟩).val < (φ k ⟨y, hy⟩).val)
    (k : ℕ) (x : W k) (hxa : (φ k x).val = (I k).a) (z : X) : x.val ≤ z := by
  by_contra hlt; push Not at hlt
  obtain ⟨k', hz⟩ := hmem z
  let j := max k k'
  have hkj : k ≤ j := le_max_left k k'
  have hzj : z ∈ W j := hWle (le_max_right k k') hz
  have hxj : x.val ∈ W j := hWle hkj x.property
  have hzx : (φ j ⟨z, hzj⟩).val < (φ j ⟨x.val, hxj⟩).val := (hlt_iff hzj hxj).1 hlt
  let mid := ((I k).a + (I k).b) / 2
  have hmid : mid ∈ (I k).set := (I k).Ioo_subset
    ⟨by dsimp [mid]; linarith [(I k).hab], by dsimp [mid]; linarith [(I k).hab]⟩
  let b := ((φ k).symm ⟨mid, hmid⟩).val
  have hbW : b ∈ W k := ((φ k).symm ⟨mid, hmid⟩).property
  have hbj : b ∈ W j := hWle hkj hbW
  have hxb : (φ j ⟨x.val, hxj⟩).val < (φ j ⟨b, hbj⟩).val := by
    have h1 : (φ k ⟨b, hbW⟩).val = mid :=
      congrArg Subtype.val ((φ k).apply_symm_apply ⟨mid, hmid⟩)
    exact (hlt_iff hxj hbj).1 ((hlt_iff x.property hbW).2
      (by rw [hxa, h1]; dsimp [mid]; linarith [(I k).hab]))
  have hWk_open_j : IsOpen ((Subtype.val ∘ (φ j).symm) ⁻¹' W k : Set (I j).set) :=
    (hWo k).preimage (continuous_subtypeVal.comp (φ j).symm.continuous)
  rw [isOpen_induced_iff] at hWk_open_j
  obtain ⟨T, hTo, hTeq⟩ := hWk_open_j
  have hxT : (φ j ⟨x.val, hxj⟩).val ∈ T := by
    have : φ j ⟨x.val, hxj⟩ ∈ Subtype.val ⁻¹' T := by
      rw [hTeq]; change ((φ j).symm (φ j ⟨x.val, hxj⟩)).val ∈ W k
      rw [(φ j).symm_apply_apply]; exact x.property
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hTo _ hxT
  let δ := min (ε / 2) (((φ j ⟨x.val, hxj⟩).val - (φ j ⟨z, hzj⟩).val) / 2)
  have hδ : 0 < δ := lt_min (half_pos hε) (half_pos (sub_pos.2 hzx))
  have hδ1 : δ ≤ ε / 2 := min_le_left _ _
  have hδ2 : δ ≤ ((φ j ⟨x.val, hxj⟩).val - (φ j ⟨z, hzj⟩).val) / 2 := min_le_right _ _
  have htIj : (φ j ⟨x.val, hxj⟩).val - δ ∈ (I j).set := (I j).Ioo_subset
    ⟨by linarith [((I j).subset_Icc (φ j ⟨z, hzj⟩).property).1],
     by linarith [((I j).subset_Icc (φ j ⟨b, hbj⟩).property).2, hxb]⟩
  have hwWk : ((φ j).symm ⟨(φ j ⟨x.val, hxj⟩).val - δ, htIj⟩).val ∈ W k := by
    have hmemT : (φ j ⟨x.val, hxj⟩).val - δ ∈ T := hball (by
      rw [Metric.mem_ball, Real.dist_eq, sub_sub_cancel_left, abs_neg, abs_of_pos hδ]; linarith)
    have : (⟨(φ j ⟨x.val, hxj⟩).val - δ, htIj⟩ : (I j).set) ∈
        (Subtype.val ∘ (φ j).symm) ⁻¹' W k := by rw [← hTeq]; exact hmemT
    exact this
  let w : W k := ⟨((φ j).symm ⟨(φ j ⟨x.val, hxj⟩).val - δ, htIj⟩).val, hwWk⟩
  have hw_lt : (φ j ⟨w.val, hWle hkj w.property⟩).val < (φ j ⟨x.val, hxj⟩).val := by
    have h1 : (⟨w.val, hWle hkj w.property⟩ : W j) =
        (φ j).symm ⟨(φ j ⟨x.val, hxj⟩).val - δ, htIj⟩ := rfl
    rw [h1, (φ j).apply_symm_apply]; linarith
  have hw_lt_k : (φ k w).val < (φ k x).val :=
    (hlt_iff w.property x.property).1 ((hlt_iff (hWle hkj w.property) hxj).2 hw_lt)
  linarith [((I k).subset_Icc (φ k w).property).1]

/-- A closed right endpoint of an open interval chart in a compatible chain is a global maximum. -/
private lemma chain_right_max {X : Type u} [TopologicalSpace X] [LinearOrder X]
    {W : ℕ → Set X} (hWo : ∀ k, IsOpen (W k)) (hWle : ∀ {k j}, k ≤ j → W k ⊆ W j)
    {I : ℕ → IntervalSpec} (φ : ∀ k, (W k : Set X) ≃ₜ (I k).set)
    (hmem : ∀ x : X, ∃ k, x ∈ W k)
    (hlt_iff : ∀ {k} {x y : X} (hx : x ∈ W k) (hy : y ∈ W k),
      x < y ↔ (φ k ⟨x, hx⟩).val < (φ k ⟨y, hy⟩).val)
    (k : ℕ) (x : W k) (hxb : (φ k x).val = (I k).b) (z : X) : z ≤ x.val := by
  by_contra hlt; push Not at hlt
  obtain ⟨k', hz⟩ := hmem z
  let j := max k k'
  have hkj : k ≤ j := le_max_left k k'
  have hzj : z ∈ W j := hWle (le_max_right k k') hz
  have hxj : x.val ∈ W j := hWle hkj x.property
  have hxz : (φ j ⟨x.val, hxj⟩).val < (φ j ⟨z, hzj⟩).val := (hlt_iff hxj hzj).1 hlt
  let mid := ((I k).a + (I k).b) / 2
  have hmid : mid ∈ (I k).set := (I k).Ioo_subset
    ⟨by dsimp [mid]; linarith [(I k).hab], by dsimp [mid]; linarith [(I k).hab]⟩
  let a := ((φ k).symm ⟨mid, hmid⟩).val
  have haW : a ∈ W k := ((φ k).symm ⟨mid, hmid⟩).property
  have haj : a ∈ W j := hWle hkj haW
  have hax : (φ j ⟨a, haj⟩).val < (φ j ⟨x.val, hxj⟩).val := by
    have h1 : (φ k ⟨a, haW⟩).val = mid :=
      congrArg Subtype.val ((φ k).apply_symm_apply ⟨mid, hmid⟩)
    exact (hlt_iff haj hxj).1 ((hlt_iff haW x.property).2
      (by rw [hxb, h1]; dsimp [mid]; linarith [(I k).hab]))
  have hWk_open_j : IsOpen ((Subtype.val ∘ (φ j).symm) ⁻¹' W k : Set (I j).set) :=
    (hWo k).preimage (continuous_subtypeVal.comp (φ j).symm.continuous)
  rw [isOpen_induced_iff] at hWk_open_j
  obtain ⟨T, hTo, hTeq⟩ := hWk_open_j
  have hxT : (φ j ⟨x.val, hxj⟩).val ∈ T := by
    have : φ j ⟨x.val, hxj⟩ ∈ Subtype.val ⁻¹' T := by
      rw [hTeq]; change ((φ j).symm (φ j ⟨x.val, hxj⟩)).val ∈ W k
      rw [(φ j).symm_apply_apply]; exact x.property
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hTo _ hxT
  let δ := min (ε / 2) (((φ j ⟨z, hzj⟩).val - (φ j ⟨x.val, hxj⟩).val) / 2)
  have hδ : 0 < δ := lt_min (half_pos hε) (half_pos (sub_pos.2 hxz))
  have hδ1 : δ ≤ ε / 2 := min_le_left _ _
  have hδ2 : δ ≤ ((φ j ⟨z, hzj⟩).val - (φ j ⟨x.val, hxj⟩).val) / 2 := min_le_right _ _
  have htIj : (φ j ⟨x.val, hxj⟩).val + δ ∈ (I j).set := (I j).Ioo_subset
    ⟨by linarith [((I j).subset_Icc (φ j ⟨a, haj⟩).property).1, hax],
     by linarith [((I j).subset_Icc (φ j ⟨z, hzj⟩).property).2]⟩
  have hwWk : ((φ j).symm ⟨(φ j ⟨x.val, hxj⟩).val + δ, htIj⟩).val ∈ W k := by
    have hmemT : (φ j ⟨x.val, hxj⟩).val + δ ∈ T := hball (by
      rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos hδ]; linarith)
    have : (⟨(φ j ⟨x.val, hxj⟩).val + δ, htIj⟩ : (I j).set) ∈
        (Subtype.val ∘ (φ j).symm) ⁻¹' W k := by rw [← hTeq]; exact hmemT
    exact this
  let w : W k := ⟨((φ j).symm ⟨(φ j ⟨x.val, hxj⟩).val + δ, htIj⟩).val, hwWk⟩
  have hx_lt : (φ j ⟨x.val, hxj⟩).val < (φ j ⟨w.val, hWle hkj w.property⟩).val := by
    have h1 : (⟨w.val, hWle hkj w.property⟩ : W j) =
        (φ j).symm ⟨(φ j ⟨x.val, hxj⟩).val + δ, htIj⟩ := rfl
    rw [h1, (φ j).apply_symm_apply]; linarith
  have hx_lt_k : (φ k x).val < (φ k w).val :=
    (hlt_iff x.property w.property).1 ((hlt_iff hxj (hWle hkj w.property)).2 hx_lt)
  linarith [((I k).subset_Icc (φ k w).property).2]

/-- Order topology induced by an exhaustive compatible chain of open interval charts. -/
private lemma orderTopology_of_chart_chain {X : Type u} [TopologicalSpace X] [LinearOrder X]
    {W : ℕ → Set X} (hWo : ∀ k, IsOpen (W k)) (hWle : ∀ {k j}, k ≤ j → W k ⊆ W j)
    {I : ℕ → IntervalSpec} (φ : ∀ k, (W k : Set X) ≃ₜ (I k).set)
    (hmem : ∀ x : X, ∃ k, x ∈ W k)
    (hlt_iff : ∀ {k} {x y : X} (hx : x ∈ W k) (hy : y ∈ W k),
      x < y ↔ (φ k ⟨x, hx⟩).val < (φ k ⟨y, hy⟩).val) :
    OrderTopology X := by
  have hIoi_open : ∀ a : X, IsOpen (Ioi a) := fun a ↦ by
    rw [isOpen_iff_forall_mem_open]
    intro x hax
    obtain ⟨k₁, ha⟩ := hmem a; obtain ⟨k₂, hx⟩ := hmem x
    let m := max k₁ k₂
    have ham := hWle (le_max_left k₁ k₂) ha
    have hxm := hWle (le_max_right k₁ k₂) hx
    let V : Set X := Subtype.val '' ((φ m) ⁻¹' (Subtype.val ⁻¹' Ioi (φ m ⟨a, ham⟩).val))
    refine ⟨V, fun _ ⟨⟨y, hym⟩, hy, h⟩ ↦ h ▸ (hlt_iff ham hym).2 hy,
      (hWo m).isOpenMap_subtypeVal _
        ((isOpen_Ioi.preimage continuous_subtypeVal).preimage (φ m).continuous),
      ⟨⟨x, hxm⟩, (hlt_iff ham hxm).1 hax, rfl⟩⟩
  have hIio_open : ∀ a : X, IsOpen (Iio a) := fun a ↦ by
    rw [isOpen_iff_forall_mem_open]
    intro x hxa
    obtain ⟨k₁, ha⟩ := hmem a; obtain ⟨k₂, hx⟩ := hmem x
    let m := max k₁ k₂
    have ham := hWle (le_max_left k₁ k₂) ha
    have hxm := hWle (le_max_right k₁ k₂) hx
    let V : Set X := Subtype.val '' ((φ m) ⁻¹' (Subtype.val ⁻¹' Iio (φ m ⟨a, ham⟩).val))
    refine ⟨V, fun _ ⟨⟨y, hym⟩, hy, h⟩ ↦ h ▸ (hlt_iff hym ham).2 hy,
      (hWo m).isOpenMap_subtypeVal _
        ((isOpen_Iio.preimage continuous_subtypeVal).preimage (φ m).continuous),
      ⟨⟨x, hxm⟩, (hlt_iff hxm ham).1 hxa, rfl⟩⟩
  have hW_convex : ∀ k {a b z : X}, a ∈ W k → b ∈ W k → a ≤ z → z ≤ b → z ∈ W k := by
    intro k a b z ha hb haz hzb
    rcases eq_or_lt_of_le haz with rfl | haz'
    · exact ha
    · rcases eq_or_lt_of_le hzb with rfl | hzb'
      · exact hb
      · obtain ⟨k', hz⟩ := hmem z
        let j := max k k'
        have hkj : k ≤ j := le_max_left k k'
        have hzj : z ∈ W j := hWle (le_max_right k k') hz
        have haj : a ∈ W j := hWle hkj ha
        have hbj : b ∈ W j := hWle hkj hb
        let E : Set ℝ := (fun w : W k ↦ (φ j ⟨w.val, hWle hkj w.property⟩).val) '' univ
        have hE_conn : IsPreconnected E := by
          have hIk_conn : IsPreconnected (univ : Set (I k).set) :=
            preconnectedSpace_iff_univ.1
              (isPreconnected_iff_preconnectedSpace.1 (I k).isPreconnected)
          have hWk_conn : IsPreconnected (univ : Set (W k)) := by
            have himg := hIk_conn.image (φ k).symm (φ k).symm.continuous.continuousOn
            rwa [image_univ, (φ k).symm.surjective.range_eq] at himg
          have hcont : Continuous (fun w : W k ↦ (φ j ⟨w.val, hWle hkj w.property⟩).val) :=
            continuous_subtypeVal.comp ((φ j).continuous.comp (continuous_subtypeVal.subtype_mk _))
          exact hWk_conn.image _ hcont.continuousOn
        have h1 : (φ j ⟨a, haj⟩).val < (φ j ⟨z, hzj⟩).val := (hlt_iff haj hzj).1 haz'
        have h2 : (φ j ⟨z, hzj⟩).val < (φ j ⟨b, hbj⟩).val := (hlt_iff hzj hbj).1 hzb'
        obtain ⟨⟨w, hw⟩, _, hweq⟩ :=
          hE_conn.ordConnected.out ⟨⟨a, ha⟩, mem_univ _, rfl⟩ ⟨⟨b, hb⟩, mem_univ _, rfl⟩
            ⟨h1.le, h2.le⟩
        have hzw : w = z := congrArg Subtype.val ((φ j).injective (Subtype.ext hweq))
        exact hzw ▸ hw
  refine ⟨TopologicalSpace.ext (funext fun S ↦ propext ⟨fun hSo ↦ ?_, fun hSord ↦ ?_⟩)⟩
  · rw [@isOpen_iff_forall_mem_open X
      (TopologicalSpace.generateFrom {s | ∃ a : X, s = Ioi a ∨ s = Iio a})]
    intro x hxS
    obtain ⟨k, hxk⟩ := hmem x
    have hSO : IsOpen ((Subtype.val ∘ (φ k).symm) ⁻¹' S : Set (I k).set) :=
      hSo.preimage (continuous_subtypeVal.comp (φ k).symm.continuous)
    rw [isOpen_induced_iff] at hSO
    obtain ⟨T, hTo, hTeq⟩ := hSO
    let t₀ := (φ k ⟨x, hxk⟩).val
    have ht₀T : t₀ ∈ T := by
      have : φ k ⟨x, hxk⟩ ∈ Subtype.val ⁻¹' T := by
        rw [hTeq]; change ((φ k).symm (φ k ⟨x, hxk⟩)).val ∈ S
        rw [(φ k).symm_apply_apply]; exact hxS
      exact this
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hTo t₀ ht₀T
    have hS_of_ball : ∀ y (hyk : y ∈ W k), |(φ k ⟨y, hyk⟩).val - t₀| < ε → y ∈ S := by
      intro y hyk hdist
      have hyT : (φ k ⟨y, hyk⟩).val ∈ T := hball (by rwa [Metric.mem_ball, Real.dist_eq])
      have : φ k ⟨y, hyk⟩ ∈ (Subtype.val ∘ (φ k).symm) ⁻¹' S := by rw [← hTeq]; exact hyT
      have h1 : ((φ k).symm (φ k ⟨y, hyk⟩)).val = y :=
        congrArg Subtype.val ((φ k).symm_apply_apply _)
      exact h1 ▸ this
    have ht₀Icc := (I k).subset_Icc (φ k ⟨x, hxk⟩).property
    rcases eq_or_lt_of_le ht₀Icc.1 with hL | hL
    · let δ := min (ε / 2) (((I k).b - (I k).a) / 2)
      have hδ : 0 < δ := lt_min (half_pos hε) (half_pos (sub_pos.2 (I k).hab))
      have hδ1 : δ ≤ ε / 2 := min_le_left _ _
      have hδ2 : δ ≤ ((I k).b - (I k).a) / 2 := min_le_right _ _
      have ht₂ : t₀ + δ ∈ (I k).set := (I k).Ioo_subset ⟨by linarith, by linarith⟩
      let b := ((φ k).symm ⟨t₀ + δ, ht₂⟩).val
      have hbW : b ∈ W k := ((φ k).symm ⟨t₀ + δ, ht₂⟩).property
      have hφb : (φ k ⟨b, hbW⟩).val = t₀ + δ :=
        congrArg Subtype.val ((φ k).apply_symm_apply ⟨t₀ + δ, ht₂⟩)
      refine ⟨Iio b, fun z hzb ↦ ?_,
        TopologicalSpace.isOpen_generateFrom_of_mem ⟨b, Or.inr rfl⟩,
        (hlt_iff hxk hbW).2 (by linarith)⟩
      have hzk : z ∈ W k :=
        hW_convex k hxk hbW (chain_left_min hWo hWle φ hmem hlt_iff k ⟨x, hxk⟩ hL.symm z) hzb.le
      have hφz_lt : (φ k ⟨z, hzk⟩).val < t₀ + δ := hφb ▸ (hlt_iff hzk hbW).1 hzb
      have hφz_ge : t₀ ≤ (φ k ⟨z, hzk⟩).val := by
        linarith [hL, ((I k).subset_Icc (φ k ⟨z, hzk⟩).property).1]
      exact hS_of_ball z hzk (by rw [abs_of_nonneg (sub_nonneg.2 hφz_ge)]; linarith)
    · rcases eq_or_lt_of_le ht₀Icc.2 with hR | hR
      · let δ := min (ε / 2) (((I k).b - (I k).a) / 2)
        have hδ : 0 < δ := lt_min (half_pos hε) (half_pos (sub_pos.2 (I k).hab))
        have hδ1 : δ ≤ ε / 2 := min_le_left _ _
        have hδ2 : δ ≤ ((I k).b - (I k).a) / 2 := min_le_right _ _
        have ht₁ : t₀ - δ ∈ (I k).set := (I k).Ioo_subset ⟨by linarith, by linarith⟩
        let a := ((φ k).symm ⟨t₀ - δ, ht₁⟩).val
        have haW : a ∈ W k := ((φ k).symm ⟨t₀ - δ, ht₁⟩).property
        have hφa : (φ k ⟨a, haW⟩).val = t₀ - δ :=
          congrArg Subtype.val ((φ k).apply_symm_apply ⟨t₀ - δ, ht₁⟩)
        refine ⟨Ioi a, fun z hza ↦ ?_,
          TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩,
          (hlt_iff haW hxk).2 (by linarith)⟩
        have hzk : z ∈ W k :=
          hW_convex k haW hxk hza.le (chain_right_max hWo hWle φ hmem hlt_iff k ⟨x, hxk⟩ hR z)
        have hφz_gt : t₀ - δ < (φ k ⟨z, hzk⟩).val := hφa ▸ (hlt_iff haW hzk).1 hza
        have hφz_le : (φ k ⟨z, hzk⟩).val ≤ t₀ := by
          linarith [hR, ((I k).subset_Icc (φ k ⟨z, hzk⟩).property).2]
        exact hS_of_ball z hzk (by rw [abs_of_nonpos (sub_nonpos.2 hφz_le)]; linarith)
      · let δ := min (ε / 2) (min (t₀ - (I k).a) ((I k).b - t₀) / 2)
        have hδ : 0 < δ := lt_min (half_pos hε) (half_pos (lt_min (sub_pos.2 hL) (sub_pos.2 hR)))
        have hδ1 : δ ≤ ε / 2 := min_le_left _ _
        have hδa : δ ≤ (t₀ - (I k).a) / 2 :=
          (min_le_right _ _).trans (by linarith [min_le_left (t₀ - (I k).a) ((I k).b - t₀)])
        have hδb : δ ≤ ((I k).b - t₀) / 2 :=
          (min_le_right _ _).trans (by linarith [min_le_right (t₀ - (I k).a) ((I k).b - t₀)])
        have ht₁ : t₀ - δ ∈ (I k).set := (I k).Ioo_subset ⟨by linarith, by linarith⟩
        have ht₂ : t₀ + δ ∈ (I k).set := (I k).Ioo_subset ⟨by linarith, by linarith⟩
        let a := ((φ k).symm ⟨t₀ - δ, ht₁⟩).val
        let b := ((φ k).symm ⟨t₀ + δ, ht₂⟩).val
        have haW : a ∈ W k := ((φ k).symm ⟨t₀ - δ, ht₁⟩).property
        have hbW : b ∈ W k := ((φ k).symm ⟨t₀ + δ, ht₂⟩).property
        have hφa : (φ k ⟨a, haW⟩).val = t₀ - δ :=
          congrArg Subtype.val ((φ k).apply_symm_apply ⟨t₀ - δ, ht₁⟩)
        have hφb : (φ k ⟨b, hbW⟩).val = t₀ + δ :=
          congrArg Subtype.val ((φ k).apply_symm_apply ⟨t₀ + δ, ht₂⟩)
        refine ⟨Ioi a ∩ Iio b, fun z ⟨hza, hzb⟩ ↦ ?_,
          @IsOpen.inter X (TopologicalSpace.generateFrom {s | ∃ a : X, s = Ioi a ∨ s = Iio a}) _ _
            (TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, Or.inl rfl⟩)
            (TopologicalSpace.isOpen_generateFrom_of_mem ⟨b, Or.inr rfl⟩),
          ⟨(hlt_iff haW hxk).2 (by linarith), (hlt_iff hxk hbW).2 (by linarith)⟩⟩
        have hzk : z ∈ W k := hW_convex k haW hbW hza.le hzb.le
        have h1 : t₀ - δ < (φ k ⟨z, hzk⟩).val := hφa ▸ (hlt_iff haW hzk).1 hza
        have h2 : (φ k ⟨z, hzk⟩).val < t₀ + δ := hφb ▸ (hlt_iff hzk hbW).1 hzb
        exact hS_of_ball z hzk (by rw [abs_lt]; constructor <;> linarith)
  · induction hSord with
    | basic s hs =>
      rcases hs with ⟨a, rfl | rfl⟩
      · exact hIoi_open a
      · exact hIio_open a
    | univ => exact isOpen_univ
    | inter s t _ _ ihs iht => exact ihs.inter iht
    | sUnion F _ ih => exact isOpen_sUnion ih

/-- A space exhausted by an increasing sequence of open interval charts with order-preserving
inclusions is linearly orderable (`LinearOrder` + `OrderTopology`). -/
private lemma linearlyOrderable_of_increasing_chart_chain {X : Type u} [TopologicalSpace X]
    (W : ℕ → Set X) (hWo : ∀ k, IsOpen (W k)) (hWmono : ∀ k, W k ⊆ W (k + 1))
    (hWcov : ⋃ k, W k = univ) (I : ℕ → IntervalSpec)
    (φ : ∀ k, (W k : Set X) ≃ₜ (I k).set)
    (hord : ∀ k (x y : W k), (φ k x).val < (φ k y).val →
      (φ (k + 1) ⟨x.val, hWmono k x.property⟩).val <
      (φ (k + 1) ⟨y.val, hWmono k y.property⟩).val) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  have hWle : ∀ {k j}, k ≤ j → W k ⊆ W j := by
    intro k j hkj
    induction hkj with
    | refl => exact Subset.rfl
    | step _ ih => exact ih.trans (hWmono _)
  have hord_le : ∀ {k j} (hkj : k ≤ j) (x y : W k),
      (φ k x).val < (φ k y).val ↔
      (φ j ⟨x.val, hWle hkj x.property⟩).val < (φ j ⟨y.val, hWle hkj y.property⟩).val := by
    have hfwd : ∀ {k j} (hkj : k ≤ j) (x y : W k),
        (φ k x).val < (φ k y).val →
        (φ j ⟨x.val, hWle hkj x.property⟩).val < (φ j ⟨y.val, hWle hkj y.property⟩).val := by
      intro k j hkj
      induction hkj with
      | refl => exact fun _ _ h ↦ h
      | step hle ih =>
        exact fun x y h ↦ hord _ ⟨x.val, hWle hle x.property⟩
          ⟨y.val, hWle hle y.property⟩ (ih x y h)
    intro k j hkj x y
    refine ⟨hfwd hkj x y, fun hlt ↦ ?_⟩
    by_contra hge; push Not at hge
    rcases eq_or_lt_of_le hge with heq | hgt
    · have : x = y := (φ k).injective (Subtype.ext heq).symm
      subst this; exact lt_irrefl _ hlt
    · exact lt_asymm hlt (hfwd hkj y x hgt)
  have hmem : ∀ x : X, ∃ k, x ∈ W k := fun x ↦ by
    have : x ∈ ⋃ k, W k := hWcov ▸ mem_univ x
    simpa only [mem_iUnion] using this
  let ltRel : X → X → Prop := fun x y ↦
    ∃ k, ∃ hx : x ∈ W k, ∃ hy : y ∈ W k, (φ k ⟨x, hx⟩).val < (φ k ⟨y, hy⟩).val
  have hlt_iff : ∀ {k} {x y : X} (hx : x ∈ W k) (hy : y ∈ W k),
      ltRel x y ↔ (φ k ⟨x, hx⟩).val < (φ k ⟨y, hy⟩).val := by
    intro k x y hx hy
    constructor
    · rintro ⟨j, hxj, hyj, hlt⟩
      have h1 := (hord_le (le_max_right k j) ⟨x, hxj⟩ ⟨y, hyj⟩).1 hlt
      exact (hord_le (le_max_left k j) ⟨x, hx⟩ ⟨y, hy⟩).2 h1
    · exact fun h ↦ ⟨k, hx, hy, h⟩
  have hirrefl : ∀ x, ¬ ltRel x x := fun x ⟨k, hx, _, h⟩ ↦ lt_irrefl _ h
  have htrans : ∀ x y z, ltRel x y → ltRel y z → ltRel x z := by
    intro x y z ⟨k₁, hx₁, hy₁, h₁⟩ ⟨k₂, hy₂, hz₂, h₂⟩
    exact ⟨max k₁ k₂, hWle (le_max_left k₁ k₂) hx₁, hWle (le_max_right k₁ k₂) hz₂,
      lt_trans ((hord_le (le_max_left k₁ k₂) ⟨x, hx₁⟩ ⟨y, hy₁⟩).1 h₁)
        ((hord_le (le_max_right k₁ k₂) ⟨y, hy₂⟩ ⟨z, hz₂⟩).1 h₂)⟩
  have htrich : ∀ x y, ltRel x y ∨ x = y ∨ ltRel y x := by
    intro x y
    obtain ⟨k₁, hx⟩ := hmem x; obtain ⟨k₂, hy⟩ := hmem y
    let m := max k₁ k₂
    have hxm := hWle (le_max_left k₁ k₂) hx
    have hym := hWle (le_max_right k₁ k₂) hy
    rcases lt_trichotomy (φ m ⟨x, hxm⟩).val (φ m ⟨y, hym⟩).val with h | h | h
    · exact Or.inl ⟨m, hxm, hym, h⟩
    · exact Or.inr (Or.inl (congrArg Subtype.val ((φ m).injective (Subtype.ext h))))
    · exact Or.inr (Or.inr ⟨m, hym, hxm, h⟩)
  let o : LinearOrder X :=
    { le := fun x y ↦ x = y ∨ ltRel x y
      lt := ltRel
      le_refl := fun _ ↦ Or.inl rfl
      le_trans := fun x y z hxy hyz ↦ by
        rcases hxy with rfl | h1
        · exact hyz
        · rcases hyz with rfl | h2
          · exact Or.inr h1
          · exact Or.inr (htrans x y z h1 h2)
      lt_iff_le_not_ge := fun x y ↦ ⟨fun h ↦ ⟨Or.inr h, fun h2 ↦ by
          rcases h2 with rfl | h3
          · exact hirrefl _ h
          · exact hirrefl _ (htrans _ _ _ h h3)⟩,
        fun ⟨h1, h2⟩ ↦ h1.resolve_left fun heq ↦ h2 (Or.inl heq.symm)⟩
      le_antisymm := fun x y h1 h2 ↦ by
        rcases h1 with rfl | h1'
        · rfl
        · rcases h2 with rfl | h2'
          · rfl
          · exact absurd (htrans _ _ _ h1' h2') (hirrefl x)
      le_total := fun x y ↦ by
        rcases htrich x y with h | rfl | h
        · exact Or.inl (Or.inr h)
        · exact Or.inl (Or.inl rfl)
        · exact Or.inr (Or.inr h)
      toDecidableLE := Classical.decRel _ }
  exact ⟨o, @orderTopology_of_chart_chain X _ o W hWo hWle I φ hmem hlt_iff⟩

/-- State of the inductive gluing chain of open interval charts. -/
private structure ChainState (X : Type u) [TopologicalSpace X] where
  W : Set X
  hWo : IsOpen W
  I : IntervalSpec
  φ : (W : Set X) ≃ₜ I.set

/-- **Classification of connected 1-manifolds with boundary:** every nonempty connected
second-countable Hausdorff space locally modelled on `[0, ∞)` is homeomorphic to `[0, 1]`,
`[0, 1)`, `ℝ`, or `Circle`. -/
theorem connected_oneManifold_with_boundary {X : Type u} [TopologicalSpace X]
    [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X]
    (hch : LocalModels.Charts X (Set.Ici (0 : ℝ))) (hne : ¬IsEmpty X) :
    Nonempty (X ≃ₜ unitInterval) ∨ Nonempty (X ≃ₜ Set.Ico (0 : ℝ) 1) ∨
      Nonempty (X ≃ₜ ℝ) ∨ Nonempty (X ≃ₜ Circle) := by
  classical
  have : Nonempty X := not_isEmpty_iff.1 hne
  by_cases hCirc : Nonempty (X ≃ₜ Circle)
  · exact Or.inr (Or.inr (Or.inr hCirc))
  obtain ⟨U, K, hUo, hψ, hcov⟩ := exists_countable_interval_cover hch
  let ψ : ∀ n, (U n : Set X) ≃ₜ (K n).set := fun n ↦ Classical.choice (hψ n)
  -- Inductive step: glue the least chart overlapping `s.W` and not contained in `s.W`.
  have hstep : ∀ s : ChainState X,
      ∃ (s' : ChainState X) (hsub : s.W ⊆ s'.W),
        (∀ (x y : s.W), (s.φ x).val < (s.φ y).val →
          (s'.φ ⟨x.val, hsub x.property⟩).val < (s'.φ ⟨y.val, hsub y.property⟩).val) ∧
        (∀ h : ∃ n, (s.W ∩ U n).Nonempty ∧ ¬ U n ⊆ s.W,
          s'.W = s.W ∪ U (Nat.find h)) := by
    intro s
    by_cases hex : ∃ n, (s.W ∩ U n).Nonempty ∧ ¬ U n ⊆ s.W
    · let n := Nat.find hex
      have hn := Nat.find_spec hex
      rcases glue_or_circle s.hWo (hUo n) s.φ (ψ n) hn.1 with hC | ⟨I', Φ, hord⟩
      · exact absurd hC hCirc
      · exact ⟨⟨s.W ∪ U n, s.hWo.union (hUo n), I', Φ⟩, subset_union_left, hord,
          fun _ ↦ rfl⟩
    · exact ⟨s, Subset.rfl, fun _ _ h ↦ h, fun h ↦ absurd h hex⟩
  choose stepFn hstep_sub hstep_ord hstep_eq using hstep
  let chain : ℕ → ChainState X := Nat.rec ⟨U 0, hUo 0, K 0, ψ 0⟩ (fun _ s ↦ stepFn s)
  have hWmono : ∀ k, (chain k).W ⊆ (chain (k + 1)).W := fun k ↦ hstep_sub (chain k)
  have hWle : ∀ {k j}, k ≤ j → (chain k).W ⊆ (chain j).W := by
    intro k j hkj
    induction hkj with
    | refl => exact Subset.rfl
    | step _ ih => exact ih.trans (hWmono _)
  -- Show `⋃ k, (chain k).W = univ`.
  have hWcov : ⋃ k, (chain k).W = univ := by
    let W_inf : Set X := ⋃ k, (chain k).W
    have hW_inf_open : IsOpen W_inf := isOpen_iUnion fun k ↦ (chain k).hWo
    have hW_inf_ne : W_inf.Nonempty := by
      let mid := ((K 0).a + (K 0).b) / 2
      have hmid : mid ∈ (K 0).set := (K 0).Ioo_subset
        ⟨by dsimp [mid]; linarith [(K 0).hab], by dsimp [mid]; linarith [(K 0).hab]⟩
      exact ⟨((ψ 0).symm ⟨mid, hmid⟩).val, mem_iUnion.2 ⟨0, ((ψ 0).symm ⟨mid, hmid⟩).property⟩⟩
    have hW_inf_cl : IsClosed W_inf := by
      rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro y hy
      have hy_cov : y ∈ ⋃ n, U n := hcov ▸ mem_univ y
      rw [mem_iUnion] at hy_cov
      obtain ⟨m, hym⟩ := hy_cov
      refine ⟨U m, ?_, hUo m, hym⟩
      intro z hzm hzW
      rw [mem_iUnion] at hzW
      obtain ⟨k₀, hzk₀⟩ := hzW
      have hex_all : ∀ k ≥ k₀, ∃ n, ((chain k).W ∩ U n).Nonempty ∧ ¬ U n ⊆ (chain k).W :=
        fun k hk ↦ ⟨m, ⟨z, hWle hk hzk₀, hzm⟩, fun hsub ↦ hy (mem_iUnion.2 ⟨k, hsub hym⟩)⟩
      let idx : ℕ → ℕ := fun i ↦ Nat.find (hex_all (k₀ + i) (Nat.le_add_right k₀ i))
      have hidx_le : ∀ i, idx i ≤ m := fun i ↦
        Nat.find_min' (hex_all (k₀ + i) (Nat.le_add_right k₀ i))
          ⟨⟨z, hWle (Nat.le_add_right k₀ i) hzk₀, hzm⟩,
            fun hsub ↦ hy (mem_iUnion.2 ⟨k₀ + i, hsub hym⟩)⟩
      have hidx_inj : Function.Injective idx := by
        intro i j hij
        by_contra hne_ij
        wlog hlt : i < j generalizing i j
        · exact this hij.symm (Ne.symm hne_ij) (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hne_ij))
        have hstep_i : (chain (k₀ + i + 1)).W = (chain (k₀ + i)).W ∪ U (idx i) :=
          hstep_eq (chain (k₀ + i)) (hex_all (k₀ + i) (Nat.le_add_right k₀ i))
        have hsub_j : U (idx i) ⊆ (chain (k₀ + j)).W := by
          have h1 : U (idx i) ⊆ (chain (k₀ + i + 1)).W := hstep_i ▸ subset_union_right
          have hle : k₀ + i + 1 ≤ k₀ + j := by omega
          exact h1.trans (hWle hle)
        have hnot_j : ¬ U (idx j) ⊆ (chain (k₀ + j)).W :=
          (Nat.find_spec (hex_all (k₀ + j) (Nat.le_add_right k₀ j))).2
        exact hnot_j (hij ▸ hsub_j)
      let f : Fin (m + 2) → Fin (m + 1) :=
        fun i ↦ ⟨idx i.val, Nat.lt_succ_of_le (hidx_le i.val)⟩
      have hf_inj : Function.Injective f := fun a b hab ↦
        Fin.ext (hidx_inj (congrArg Fin.val hab))
      have hcard := Fintype.card_le_of_injective f hf_inj
      simp at hcard
    exact IsClopen.eq_univ ⟨hW_inf_cl, hW_inf_open⟩ hW_inf_ne
  -- Build the compatible linear order and classify via `connected_separable_lots`.
  have hLOTS : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
    linearlyOrderable_of_increasing_chart_chain (fun k ↦ (chain k).W) (fun k ↦ (chain k).hWo)
      hWmono hWcov (fun k ↦ (chain k).I) (fun k ↦ (chain k).φ) (fun k ↦ hstep_ord (chain k))
  have hns : ¬ Subsingleton X := by
    intro hss
    let t₁ := (2 * (K 0).a + (K 0).b) / 3
    let t₂ := ((K 0).a + 2 * (K 0).b) / 3
    have ht₁ : t₁ ∈ (K 0).set :=
      (K 0).Ioo_subset ⟨by dsimp [t₁]; linarith [(K 0).hab], by dsimp [t₁]; linarith [(K 0).hab]⟩
    have ht₂ : t₂ ∈ (K 0).set :=
      (K 0).Ioo_subset ⟨by dsimp [t₂]; linarith [(K 0).hab], by dsimp [t₂]; linarith [(K 0).hab]⟩
    have heq : ((ψ 0).symm ⟨t₁, ht₁⟩).val = ((ψ 0).symm ⟨t₂, ht₂⟩).val := Subsingleton.elim _ _
    have ht_eq : t₁ = t₂ := congrArg Subtype.val ((ψ 0).symm.injective (Subtype.ext heq))
    dsimp [t₁, t₂] at ht_eq
    linarith [(K 0).hab]
  rcases connected_separable_lots hLOTS with hE | hU | hI | hH | hR
  · obtain ⟨e⟩ := hE
    exact absurd ⟨fun x ↦ (e x).elim⟩ hne
  · obtain ⟨e⟩ := hU
    exact absurd (e.toEquiv.subsingleton) hns
  · exact Or.inl hI
  · exact Or.inr (Or.inl hH)
  · exact Or.inr (Or.inr (Or.inl hR))

/-- **Classification of connected 1-manifolds:** every nonempty connected second-countable
Hausdorff locally 1-Euclidean space is homeomorphic to `ℝ` or `Circle`. -/
theorem connected_oneManifold {X : Type u} [TopologicalSpace X]
    [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X]
    (hch : LocalModels.Charts X ℝ) (hne : ¬IsEmpty X) :
    Nonempty (X ≃ₜ ℝ) ∨ Nonempty (X ≃ₜ Circle) := by
  have hhl : LocalModels.Charts X (Set.Ici (0 : ℝ)) :=
    @TargetSpaceClosures.locallyHalfLine_of_locallyOneEuclidean X _ hch
  have hvar : LocalModels.Variable false X := ⟨fun x ↦ ⟨1, by
    change LocalModels.At x (Fin 1 → ℝ)
    exact (hch.out x).change (Homeomorph.funUnique (Fin 1) ℝ).symm⟩⟩
  rcases connected_oneManifold_with_boundary hhl hne with hI | hH | hR | hC
  · exfalso
    obtain ⟨e⟩ := hI
    exact TargetSpaceClosures.not_locallyEuclidean_unitInterval
      ((LocalModels.variable_iff e).1 hvar)
  · exfalso
    obtain ⟨e⟩ := hH
    exact TargetSpaceClosures.not_locallyEuclidean_halfOpenInterval
      ((LocalModels.variable_iff e).1 hvar)
  · exact Or.inl hR
  · exact Or.inr hC

/-- `ℝ` is not compact. -/
private lemma not_compactSpace_real : ¬CompactSpace ℝ := by
  intro hc
  obtain ⟨M, hM⟩ := (isCompact_univ (X := ℝ)).isBounded.subset_closedBall 0
  have h1 : dist (|M| + 1) (0 : ℝ) ≤ M := hM (mem_univ _)
  rw [Real.dist_eq, sub_zero, abs_of_pos (by linarith [abs_nonneg M])] at h1
  linarith [le_abs_self M]

/-- **Classification of compact connected 1-manifolds:** every nonempty compact connected
second-countable Hausdorff locally 1-Euclidean space is homeomorphic to `Circle`. -/
theorem compact_connected_oneManifold {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X]
    (hch : LocalModels.Charts X ℝ) (hne : ¬IsEmpty X) :
    Nonempty (X ≃ₜ Circle) := by
  rcases connected_oneManifold hch hne with hR | hC
  · exfalso
    obtain ⟨e⟩ := hR
    exact not_compactSpace_real e.compactSpace
  · exact hC

/-- **Classification of non-compact connected 1-manifolds:** every non-compact connected
second-countable Hausdorff locally 1-Euclidean space is homeomorphic to `ℝ`. -/
theorem noncompact_connected_oneManifold {X : Type u} [TopologicalSpace X]
    [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X]
    (hnc : ¬CompactSpace X) (hch : LocalModels.Charts X ℝ) :
    Nonempty (X ≃ₜ ℝ) := by
  have hne : ¬IsEmpty X := fun h ↦ by
    have : Subsingleton X := ⟨fun a _ ↦ h.elim a⟩
    exact hnc (@Finite.compactSpace X _ (Finite.of_subsingleton))
  rcases connected_oneManifold hch hne with hR | hC
  · exact hR
  · obtain ⟨e⟩ := hC
    exact absurd e.symm.compactSpace hnc

/-- **Classification of compact connected 1-manifolds with nonempty boundary:** every compact
connected second-countable Hausdorff space locally modelled on `[0, ∞)` that is not locally
1-Euclidean is homeomorphic to `[0, 1]`. -/
theorem compact_connected_oneManifold_with_boundary_not_manifold {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X]
    (hch : LocalModels.Charts X (Set.Ici (0 : ℝ))) (hnm : ¬LocalModels.Charts X ℝ) :
    Nonempty (X ≃ₜ unitInterval) := by
  have hne : ¬IsEmpty X := fun h ↦ hnm ⟨fun x ↦ h.elim x⟩
  rcases connected_oneManifold_with_boundary hch hne with hI | hH | hR | hC
  · exact hI
  · exfalso
    obtain ⟨e⟩ := hH
    have hcomp : IsCompact (Set.Ico (0 : ℝ) 1) := isCompact_iff_compactSpace.2 e.compactSpace
    have hcl : IsClosed (Set.Ico (0 : ℝ) 1) := hcomp.isClosed
    have h1 : (1 : ℝ) ∈ Set.Ico (0 : ℝ) 1 := hcl.closure_subset (by
      rw [closure_Ico (zero_ne_one : (0 : ℝ) ≠ 1)]; exact ⟨zero_le_one, le_rfl⟩)
    exact lt_irrefl (1 : ℝ) h1.2
  · exfalso
    obtain ⟨e⟩ := hR
    exact not_compactSpace_real e.compactSpace
  · exfalso
    obtain ⟨e⟩ := hC
    exact hnm ((LocalModels.charts_iff e).2 LocalModels.circle)

/-- **Classification of non-compact connected 1-manifolds with nonempty boundary:** every
non-compact connected second-countable Hausdorff space locally modelled on `[0, ∞)` that is not
locally 1-Euclidean is homeomorphic to `[0, 1)`. -/
theorem noncompact_connected_oneManifold_with_boundary_not_manifold {X : Type u}
    [TopologicalSpace X] [PreconnectedSpace X] [SecondCountableTopology X] [T2Space X]
    (hnc : ¬CompactSpace X) (hch : LocalModels.Charts X (Set.Ici (0 : ℝ)))
    (hnm : ¬LocalModels.Charts X ℝ) :
    Nonempty (X ≃ₜ Set.Ico (0 : ℝ) 1) := by
  have hne : ¬IsEmpty X := fun h ↦ hnm ⟨fun x ↦ h.elim x⟩
  rcases connected_oneManifold_with_boundary hch hne with hI | hH | hR | hC
  · obtain ⟨e⟩ := hI
    exact absurd e.symm.compactSpace hnc
  · exact hH
  · obtain ⟨e⟩ := hR
    exact absurd ((LocalModels.charts_iff e).2 LocalModels.line) hnm
  · obtain ⟨e⟩ := hC
    exact absurd e.symm.compactSpace hnc

end InductiveChain

end TopologyByExample.Characterisations
