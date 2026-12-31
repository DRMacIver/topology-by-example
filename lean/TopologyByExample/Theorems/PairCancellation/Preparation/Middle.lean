/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Preparation.Move
import Mathlib.Algebra.Order.GroupWithZero.OrderIso
import Mathlib.Order.Interval.Set.OrderIso

/-!
# Moving the middle part relative to the tails

The two compact end pieces are stationary, so their union is
avoided throughout the motion of the open middle interval.
Removing those pieces from the patch lets us use the arc theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation

open Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {X : Type} [MetricSpace X] [CompactSpace X] {e : V → X} {f : X ≃ₜ X}
  {G : Isotopy X} {O W : Set X} {u v : ℝ}

/-- Move an image arc to the prescribed position when its middle
part ends clear of the source and the tails are stationary. -/
theorem move_middle (he : IsOpenEmbedding e) (hu : 0 < u) (huv : u < v) (hv : v < 1)
    (ho : IsOpen O) (hf : ∀ x ∈ O, f x ≠ x)
    (hw : IsOpen W) (hfix : ∀ t x, x ∈ W → G.map t x = x)
    (htail : ∀ s ∈ Icc (0 : ℝ) 1, s ∉ Ioo u v → f (e (s, 0)) ∈ W)
    (ht : ∀ t s, s ∈ Ioo u v → G.map t (f (e (s, 0))) ∈ O)
    (hγ : ∀ s ∈ Icc u v, ∀ r ∈ Icc (0 : ℝ) 1, G.map 1 (f (e (s, 0))) ≠ e (r, 0)) :
    ∃ P Q : Isotopy X, Supported P O ∧ Supported Q O ∧
      (∀ x, Q.map 1 (f (P.map 1 x)) = x ↔ f x = x) ∧
      (∀ s ∈ Icc (0 : ℝ) 1, P.map 1 (e (s, 0)) = e (s, 0)) ∧
      ∀ s ∈ Icc (0 : ℝ) 1, Q.map 1 (f (e (s, 0))) = G.map 1 (f (e (s, 0))) := by
  let j := (OrderIso.mulLeft₀ (v - u) (sub_pos.mpr huv)).trans (OrderIso.addRight u)
  have h₀ : j 0 = u := by
    change (v - u) * 0 + u = u
    rw [mul_zero, zero_add]
  have h₁ : j 1 = v := by
    change (v - u) * 1 + u = v
    rw [mul_one, sub_add_cancel]
  have hj : j '' Icc 0 1 = Icc u v := by rw [j.image_Icc, h₀, h₁]
  have hjo : j '' Ioo 0 1 = Ioo u v := by rw [j.image_Ioo, h₀, h₁]
  let α (s : ℝ) := e (s, 0)
  let β := f ∘ α ∘ j
  let C := α '' Icc 0 1
  let B := (f ∘ α) '' (Icc 0 1 \ Ioo u v)
  have ha : Continuous α := he.continuous.comp (continuous_id.prodMk continuous_const)
  have hb : IsCompact B :=
    (isCompact_Icc.inter_right isOpen_Ioo.isClosed_compl).image (f.continuous.comp ha)
  have hI : Icc u v ⊆ Icc (0 : ℝ) 1 := Icc_subset_Icc hu.le hv.le
  have him : f '' C = β '' Icc 0 1 ∪ B := by
    have hi : Icc (0 : ℝ) 1 = Icc u v ∪ (Icc 0 1 \ Ioo u v) := by
      refine Subset.antisymm (fun s hs ↦ ?_) (union_subset hI sdiff_subset)
      by_cases h : s ∈ Ioo u v
      · exact Or.inl (Ioo_subset_Icc_self h)
      exact Or.inr ⟨hs, h⟩
    change f '' (α '' Icc 0 1) = ((f ∘ α) ∘ j) '' Icc 0 1 ∪ B
    rw [image_comp, hj, ← image_comp, hi, image_union]
  have ht' (t s) (hs : s ∈ Ioo (0 : ℝ) 1) : G.map t (β s) ∈ O \ B := by
    have hs' : j s ∈ Ioo u v := hjo ▸ mem_image_of_mem j hs
    refine ⟨ht t _ hs', ?_⟩
    rintro ⟨r, hr, heq⟩
    have heq' := (G.map t).injective ((hfix t _ (htail _ hr.1 hr.2)).trans heq)
    have hr' : r = j s := congrArg Prod.fst (he.injective (f.injective heq'))
    exact hr.2 (hr'.symm ▸ hs')
  have hd : Disjoint ((G.map 1 ∘ β) '' Icc 0 1) C := by
    apply disjoint_left.mpr
    rintro _ ⟨s, hs, rfl⟩ ⟨r, hr, heq⟩
    exact hγ _ (hj ▸ mem_image_of_mem j hs) _ hr heq.symm
  have hl : β 0 ∈ W := by
    change f (e (j 0, 0)) ∈ W
    rw [h₀]
    exact htail u (hI (left_mem_Icc.mpr huv.le)) fun h ↦ h.1.false
  have hr : β 1 ∈ W := by
    change f (e (j 1, 0)) ∈ W
    rw [h₁]
    exact htail v (hI (right_mem_Icc.mpr huv.le)) fun h ↦ h.2.false
  let k := j.toHomeomorph.prodCongr (Homeomorph.refl (ℝ × ℝ))
  obtain ⟨P, Q, hp, hq, hfix', hp', hq', hm⟩ := move_arc
    (f.isOpenEmbedding.comp (he.comp k.isOpenEmbedding)) (fun s ↦ rfl)
    (ho.sdiff hb.isClosed) (fun x hx ↦ hf x hx.1) (isCompact_Icc.image ha)
    (on_axis he _) hb (disjoint_left.mpr fun _ hz ↦ hz.2) him G hw hl hr hfix ht' hd
  refine ⟨P, Q, hp.mono sdiff_subset, hq.mono sdiff_subset, hfix',
    fun s hs ↦ hp' (mem_image_of_mem _ hs), fun s hs ↦ ?_⟩
  by_cases h : s ∈ Ioo u v
  · obtain ⟨r, hr, rfl⟩ := (show s ∈ j '' Icc 0 1 by rw [hj]; exact Ioo_subset_Icc_self h)
    exact hm r hr
  exact (hq' (mem_image_of_mem _ ⟨hs, h⟩)).trans (hfix 1 _ (htail _ hs h)).symm

end TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation
