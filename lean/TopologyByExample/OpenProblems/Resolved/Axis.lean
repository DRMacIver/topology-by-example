/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
import Mathlib.Topology.Order.IntermediateValue

/-!
# The start of an axis of a fixed point free homeomorphism

In a Hausdorff space in which any two points are joined by exactly one arc, two injective paths
with the same end points have the same image. If `h` is a homeomorphism of such a space without
fixed points, then some arc from a point `x` to `h x` meets its image under `h` only at `h x`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval

namespace TopologyByExample.ArcAxis

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Two arcs with the same end points are equal. -/
def UniqueArcs (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x y : X) (A B : Set X),
    (∃ e : I ≃ₜ ↥A, (e 0).val = x ∧ (e 1).val = y) →
    (∃ e : I ≃ₜ ↥B, (e 0).val = x ∧ (e 1).val = y) → A = B

/-- Different points of an arc connected space are the ends of an injective path. -/
theorem exists_path [ArcConnectedSpace X] {x y : X} (h : x ≠ y) :
    ∃ f : ℝ → X, Continuous f ∧ InjOn f (Icc 0 1) ∧ f 0 = x ∧ f 1 = y := by
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc x y h
  refine ⟨p.extend, p.continuous_extend, fun s hs t ht hst ↦ ?_, p.extend_zero, p.extend_one⟩
  rw [p.extend_apply hs, p.extend_apply ht] at hst
  exact congrArg Subtype.val (hp.injective hst)

variable [T2Space X]

/-- An injective path on a compact interval parametrizes an arc. -/
theorem exists_homeomorph {f : ℝ → X} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Icc a b))
    (hi : InjOn f (Icc a b)) :
    ∃ e : I ≃ₜ ↥(f '' Icc a b), (e 0).val = f a ∧ (e 1).val = f b := by
  have hmem (t : I) : a + t * (b - a) ∈ Icc a b := by
    have h1 := t.property.1
    have h2 := t.property.2
    constructor <;> nlinarith
  have hsurj {x : ℝ} (hx : x ∈ Icc a b) : ∃ t : I, a + t * (b - a) = x := by
    have hba : 0 < b - a := sub_pos.mpr hab
    refine ⟨⟨(x - a) / (b - a), div_nonneg (sub_nonneg.mpr hx.1) hba.le,
      (div_le_one hba).mpr (by linarith [hx.2])⟩, ?_⟩
    change a + (x - a) / (b - a) * (b - a) = x
    rw [div_mul_cancel₀ _ hba.ne']
    ring
  let g : I → ↥(f '' Icc a b) := fun t ↦ ⟨f (a + t * (b - a)), mem_image_of_mem f (hmem t)⟩
  have hg : Continuous g := Continuous.subtype_mk
    (hf.comp_continuous (continuous_const.add (continuous_subtypeVal.mul continuous_const)) hmem) _
  have hgi : Function.Injective g := fun s t h ↦ by
    have h1 := hi (hmem s) (hmem t) (congrArg Subtype.val h)
    exact Subtype.ext (mul_right_cancel₀ (sub_pos.mpr hab).ne' (add_left_cancel h1))
  have hgs : Function.Surjective g := by
    rintro ⟨_, x, hx, rfl⟩
    obtain ⟨t, rfl⟩ := hsurj hx
    exact ⟨t, rfl⟩
  refine ⟨hg.homeoOfEquivCompactToT2 (f := Equiv.ofBijective g ⟨hgi, hgs⟩), ?_, ?_⟩
  · change f (a + ((0 : I) : ℝ) * (b - a)) = f a
    rw [Icc.coe_zero, zero_mul, add_zero]
  · change f (a + ((1 : I) : ℝ) * (b - a)) = f b
    rw [Icc.coe_one, one_mul, add_sub_cancel]

/-- Two injective paths with the same end points have the same image. -/
theorem UniqueArcs.image_eq (hu : UniqueArcs X) {f g : ℝ → X} {a b c d : ℝ} (hab : a < b)
    (hcd : c < d) (hf : ContinuousOn f (Icc a b)) (hfi : InjOn f (Icc a b))
    (hg : ContinuousOn g (Icc c d)) (hgi : InjOn g (Icc c d)) (h1 : f a = g c) (h2 : f b = g d) :
    f '' Icc a b = g '' Icc c d := by
  obtain ⟨e, he0, he1⟩ := exists_homeomorph hab hf hfi
  obtain ⟨e', he0', he1'⟩ := exists_homeomorph hcd hg hgi
  exact hu (f a) (f b) _ _ ⟨e, he0, he1⟩ ⟨e', he0'.trans h1.symm, he1'.trans h2.symm⟩

/-- Two injective paths with the same end points in the opposite order have the same image. -/
theorem UniqueArcs.image_eq_swap (hu : UniqueArcs X) {f g : ℝ → X} {a b c d : ℝ} (hab : a < b)
    (hcd : c < d) (hf : ContinuousOn f (Icc a b)) (hfi : InjOn f (Icc a b))
    (hg : ContinuousOn g (Icc c d)) (hgi : InjOn g (Icc c d)) (h1 : f a = g d) (h2 : f b = g c) :
    f '' Icc a b = g '' Icc c d := by
  have hneg : (fun t : ℝ ↦ -t) '' Icc (-d) (-c) = Icc c d := by
    rw [image_neg_eq_neg, neg_Icc, neg_neg, neg_neg]
  have hmaps : MapsTo (fun t : ℝ ↦ -t) (Icc (-d) (-c)) (Icc c d) := fun t ht ↦
    hneg ▸ mem_image_of_mem _ ht
  have h := hu.image_eq (g := g ∘ fun t ↦ -t) hab (neg_lt_neg hcd) hf hfi
    (hg.comp continuous_neg.continuousOn hmaps) (hgi.comp neg_injective.injOn hmaps)
    (by simp only [Function.comp_apply, neg_neg, h1])
    (by simp only [Function.comp_apply, neg_neg, h2])
  rw [h, image_comp, hneg]

/-- Some arc from a point to its image meets the image arc only at the common end. -/
theorem exists_start [ArcConnectedSpace X] [Nonempty X] (hu : UniqueArcs X) (h : X ≃ₜ X)
    (hfix : ∀ x, h x ≠ x) :
    ∃ p : ℝ → X, Continuous p ∧ InjOn p (Icc 0 1) ∧ p 1 = h (p 0) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, p s = h (p t) → s = 1 := by
  obtain ⟨z⟩ := ‹Nonempty X›
  obtain ⟨γ, hγ, hi, h0, h1⟩ := exists_path (hfix z).symm
  let S : Set ℝ := Icc 0 1 ∩ γ ⁻¹' (h '' (γ '' Icc 0 1))
  have hS : IsCompact S := isCompact_Icc.inter_right
    (((isCompact_Icc.image hγ).image h.continuous).isClosed.preimage hγ)
  have h01 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h11 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hSn : S.Nonempty := ⟨1, h11, γ 0, mem_image_of_mem γ h01, by rw [h0, h1]⟩
  obtain ⟨u, ⟨hu1, _, ⟨v, hv, rfl⟩, huv⟩, hmin⟩ := hS.exists_isLeast hSn
  rcases lt_trichotomy v u with hlt | rfl | hlt
  · have hpos : 0 < u - v := sub_pos.mpr hlt
    have hmem {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
        v + s * (u - v) ∈ Icc v u := by
      constructor <;> nlinarith [hs.1, hs.2]
    have hsub : Icc v u ⊆ Icc 0 1 := Icc_subset_Icc hv.1 hu1.2
    refine ⟨fun s ↦ γ (v + s * (u - v)), by fun_prop, fun s hs t ht hst ↦ ?_, ?_,
      fun s hs t ht hst ↦ ?_⟩
    · have := hi (hsub (hmem hs)) (hsub (hmem ht)) hst
      exact mul_right_cancel₀ hpos.ne' (add_left_cancel this)
    · simp only [one_mul, zero_mul, add_zero, add_sub_cancel]
      exact huv.symm
    · have h2 : v + s * (u - v) ∈ S :=
        ⟨hsub (hmem hs), _, mem_image_of_mem γ (hsub (hmem ht)), hst.symm⟩
      have h3 := hmin h2
      nlinarith [hs.2]
  · exact (hfix _ huv).elim
  · exfalso
    have hu1' : u < 1 := hlt.trans_le hv.2
    have hv0 : 0 < v := hu1.1.trans_lt hlt
    have himg : γ '' Icc u 1 = (h ∘ γ) '' Icc 0 v :=
      hu.image_eq_swap hu1' hv0 hγ.continuousOn (hi.mono (Icc_subset_Icc_left hu1.1))
        (h.continuous.comp hγ).continuousOn
        (h.injective.comp_injOn (hi.mono (Icc_subset_Icc_right hv.2))) huv.symm (by
          rw [Function.comp_apply, h0, h1])
    have hex (s : Icc (0 : ℝ) v) : ∃ t : I, γ t = h (γ s) := by
      have hs : (h ∘ γ) s ∈ γ '' Icc u 1 := himg ▸ mem_image_of_mem _ s.property
      obtain ⟨t, ht, hts⟩ := hs
      exact ⟨⟨t, hu1.1.trans ht.1, ht.2⟩, hts⟩
    choose g hg using hex
    have hemb : IsEmbedding fun t : I ↦ γ t :=
      ((hγ.comp continuous_subtypeVal).isClosedEmbedding fun s t hst ↦
        Subtype.ext (hi s.property t.property hst)).isEmbedding
    have hgc : Continuous g := by
      rw [hemb.continuous_iff]
      have : (fun t : I ↦ γ t) ∘ g = fun s : Icc (0 : ℝ) v ↦ h (γ s) := funext hg
      rw [this]
      exact h.continuous.comp (hγ.comp continuous_subtypeVal)
    have : PreconnectedSpace (Icc (0 : ℝ) v) :=
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
    have hgv : (g ⟨v, hv0.le, le_rfl⟩ : ℝ) = u :=
      hi (g _).property hu1 ((hg _).trans huv)
    obtain ⟨s, hs⟩ := intermediate_value_univ₂ (a := (⟨v, hv0.le, le_rfl⟩ : Icc (0 : ℝ) v))
      (b := ⟨0, le_rfl, hv0.le⟩) (f := fun s ↦ (g s : ℝ)) (g := fun s ↦ (s : ℝ))
      (continuous_subtypeVal.comp hgc) continuous_subtypeVal (by
        simp only [hgv]
        exact hlt.le) (g _).property.1
    have h2 := hg s
    rw [show (g s : ℝ) = s from hs] at h2
    exact hfix _ h2.symm

end TopologyByExample.ArcAxis
