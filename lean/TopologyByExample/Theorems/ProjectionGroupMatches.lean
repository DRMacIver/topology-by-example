/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupCrossing
import Mathlib.Tactic.TypeStar

/-!
# Matching points across clopen subspaces

A point of one summand can be carried to a point of the other exactly
when a homeomorphism of clopen neighbourhoods carries the former to the
latter. This gives criteria for rigidity and commutation referring only
to the summands and their clopen subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.IndependentProjection

open HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism of clopen neighbourhoods carries one point to the other. -/
@[expose] def ClopenMatch (x : X) (y : Y) : Prop :=
  ∃ (U : Set X) (V : Set Y), IsClopen U ∧ IsClopen V ∧
    ∃ (e : U ≃ₜ V) (hx : x ∈ U), (e ⟨x, hx⟩).val = y

private theorem swap_matching_clopens {U : Set X} {V : Set Y} (hu : IsClopen U)
    (hv : IsClopen V) (e : U ≃ₜ V) :
    ∃ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), ∀ x : U, h (Sum.inl x.val) = Sum.inr (e x).val := by
  classical
  let p : U ⊕ ↥(Uᶜ) ≃ₜ X := (Equiv.Set.sumCompl U).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hu.isOpen.isOpenMap_subtypeVal, hu.compl.isOpen.isOpenMap_subtypeVal⟩)
  let q : V ⊕ ↥(Vᶜ) ≃ₜ Y := (Equiv.Set.sumCompl V).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hv.isOpen.isOpenMap_subtypeVal, hv.compl.isOpen.isOpenMap_subtypeVal⟩)
  let r : (U ⊕ V) ⊕ ↥(Uᶜ) ⊕ ↥(Vᶜ) ≃ₜ X ⊕ Y :=
    (Homeomorph.sumSumSumComm _ _ _ _).trans (p.sumCongr q)
  let k := ((e.sumCongr e.symm).trans (Homeomorph.sumComm _ _)).sumCongr
    (Homeomorph.refl (↥(Uᶜ) ⊕ ↥(Vᶜ)))
  refine ⟨(r.symm.trans k).trans r, fun x ↦ ?_⟩
  change r (k (r.symm (r (Sum.inl (Sum.inl x))))) = _
  rw [r.symm_apply_apply]
  rfl

/-- Pointed clopen matches are exactly the pairs in a common orbit of the sum. -/
theorem clopenMatch_iff (x : X) (y : Y) :
    ClopenMatch x y ↔ ∃ h : (X ⊕ Y) ≃ₜ (X ⊕ Y), h (Sum.inl x) = Sum.inr y := by
  constructor
  · rintro ⟨U, V, hu, hv, e, hx, rfl⟩
    obtain ⟨h, he⟩ := swap_matching_clopens hu hv e
    exact ⟨h, he ⟨x, hx⟩⟩
  rintro ⟨h, he⟩
  let U := (h ∘ Sum.inl) ⁻¹' range Sum.inr
  let V := (h.symm ∘ Sum.inr) ⁻¹' range Sum.inl
  have hu : IsClopen U := isClopen_range_inr.preimage (h.continuous.comp continuous_inl)
  have hv : IsClopen V := isClopen_range_inl.preimage (h.symm.continuous.comp continuous_inr)
  let i : U → X ⊕ Y := h ∘ Sum.inl ∘ Subtype.val
  let j : V → X ⊕ Y := Sum.inr ∘ Subtype.val
  have hi : IsEmbedding i :=
    h.isEmbedding.comp (IsEmbedding.inl.comp IsEmbedding.subtypeVal)
  have hj : IsEmbedding j := IsEmbedding.inr.comp IsEmbedding.subtypeVal
  have hr : range i = range j := by
    ext z
    constructor
    · rintro ⟨⟨u, v, hvu⟩, rfl⟩
      have hm : v ∈ V := ⟨u, (h.symm_apply_eq.mpr hvu).symm⟩
      exact ⟨⟨v, hm⟩, hvu⟩
    rintro ⟨⟨v, u, huv⟩, rfl⟩
    have hm : u ∈ U := ⟨v, h.symm_apply_eq.mp huv.symm⟩
    exact ⟨⟨u, hm⟩, (h.symm_apply_eq.mp huv.symm).symm⟩
  let p := hi.toHomeomorph.trans (Homeomorph.setCongr hr)
  have hx : x ∈ U := ⟨y, he.symm⟩
  refine ⟨U, V, hu, hv, p.trans hj.toHomeomorph.symm, hx, Sum.inr_injective (α := X) ?_⟩
  exact (congrArg Subtype.val (hj.toHomeomorph.apply_symm_apply (p ⟨x, hx⟩))).trans he

/-- A sum is rigid if and only if both summands are rigid and no two points
on opposite sides have homeomorphic pointed clopen neighbourhoods. -/
theorem rigidSpace_sum_iff (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    RigidSpace (X ⊕ Y) ↔ RigidSpace X ∧ RigidSpace Y ∧ ∀ (x : X) (y : Y), ¬ClopenMatch x y := by
  constructor
  · intro _
    refine ⟨⟨fun f ↦ sumMapLeft_injective (Y := Y) ?_⟩,
      ⟨fun g ↦ sumMapRight_injective (X := X) ?_⟩, fun x y h ↦ ?_⟩
    · rw [RigidSpace.out (sumMapLeft f), RigidSpace.out (sumMapLeft (Homeomorph.refl X))]
    · rw [RigidSpace.out (sumMapRight g), RigidSpace.out (sumMapRight (Homeomorph.refl Y))]
    obtain ⟨e, he⟩ := (clopenMatch_iff x y).mp h
    simp [RigidSpace.out e] at he
  rintro ⟨_, _, hn⟩
  have stays (f : (X ⊕ Y) ≃ₜ (X ⊕ Y)) (x : X) : f (Sum.inl x) ∈ range Sum.inl := by
    cases he : f (Sum.inl x) with
    | inl w => exact mem_range_self w
    | inr y => exact (hn x y ((clopenMatch_iff x y).mpr ⟨f, he⟩)).elim
  apply sum_rigid_of_inv
  intro h
  apply Subset.antisymm
  · rintro _ ⟨_, ⟨x, rfl⟩, rfl⟩
    exact stays h x
  rintro _ ⟨x, rfl⟩
  exact ⟨_, stays h.symm x, h.apply_symm_apply _⟩

private theorem sumMapLeft_preserves (f : X ≃ₜ X) (z : X ⊕ Y) :
    sumMapLeft f z ∈ range Sum.inl ↔ z ∈ range Sum.inl := by cases z <;> simp

private theorem sumMapRight_preserves (g : Y ≃ₜ Y) (z : X ⊕ Y) :
    sumMapRight g z ∈ range Sum.inl ↔ z ∈ range Sum.inl := by cases z <;> simp

/-- Commutativity on both summands suffices precisely when every matching
pair consists of points fixed by the respective summand groups. -/
theorem abelianHomeomorphismGroup_sum_iff (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] :
    AbelianHomeomorphismGroup (X ⊕ Y) ↔
      AbelianHomeomorphismGroup X ∧ AbelianHomeomorphismGroup Y ∧
        ∀ (x : X) (y : Y), ClopenMatch x y →
          (∀ f : X ≃ₜ X, f x = x) ∧ (∀ g : Y ≃ₜ Y, g y = y) := by
  rw [abelianHomeomorphismGroup_sum_iff_fixedCrossings]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · intro hf x y hm
    obtain ⟨h, he⟩ := (clopenMatch_iff x y).mp hm
    have he' := h.symm_apply_eq.mpr he.symm
    constructor
    · intro f
      exact Sum.inl_injective (hf (Sum.inl x) h (by simp [he]) _ (sumMapLeft_preserves f))
    intro g
    exact Sum.inr_injective (hf (Sum.inr y) h.symm (by simp [he']) _ (sumMapRight_preserves g))
  rintro ht (x | y) h he k hk
  · obtain ⟨f, g, rfl⟩ := exists_sumCongr_of_preserves k hk
    have hr : h (Sum.inl x) ∈ range Sum.inr := by
      rw [← compl_range_inl]
      exact fun hn ↦ he (iff_of_true hn (mem_range_self x))
    obtain ⟨y, hy⟩ := hr
    exact congrArg Sum.inl ((ht x y ((clopenMatch_iff x y).mpr ⟨h, hy.symm⟩)).1 f)
  obtain ⟨f, g, rfl⟩ := exists_sumCongr_of_preserves k hk
  have hl : h (Sum.inr y) ∈ range Sum.inl := by
    by_contra hn
    exact he (iff_of_false hn (by simp))
  obtain ⟨x, hx⟩ := hl
  exact congrArg Sum.inr ((ht x y ((clopenMatch_iff x y).mpr
    ⟨h.symm, h.symm_apply_eq.mpr hx⟩)).2 g)

end TopologyByExample.IndependentProjection
