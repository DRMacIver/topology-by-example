/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocallyFinite.Increment
public import TopologyByExample.Theorems.PL.Motion.Inverse

/-!
# The chain isotopy on an arbitrary order complex

The finite chain motion and its inverse preserve each finite
suborder and have coordinate formulas independent of the suborder.
Joint continuity follows by testing both directions on finite pieces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL.OrderSpace

open scoped unitInterval

variable {P Q : Type*} [PartialOrder P] [PartialOrder Q]

/-- Apply the increasing bijection to all cumulative masses on the supporting chain. -/
def rescale (f : ℝ ≃o ℝ) (h₀ : f 0 = 0) (h₁ : f 1 = 1) (x : OrderSpace P) : OrderSpace P :=
  (exists_reparametrization f h₀ h₁ x).choose

theorem rescale_weight (f : ℝ ≃o ℝ) (h₀ : f 0 = 0) (h₁ : f 1 = 1) (x : OrderSpace P) :
    (rescale f h₀ h₁ x).weight = stepWeight f x :=
  (exists_reparametrization f h₀ h₁ x).choose_spec

theorem rescale_place [Fintype Q] (e : Q ↪o P)
    (f : ℝ ≃o ℝ) (h₀ : f 0 = 0) (h₁ : f 1 = 1) (x : McCord.Realization Q) :
    rescale f h₀ h₁ (place e x) = place e (reparametrize f h₀ h₁ x) := by
  apply WeakRealization.ext
  rw [rescale_weight]
  exact stepWeight_place e f h₀ h₁ x

theorem rescale_inverse {f g : ℝ ≃o ℝ} {h₀ : f 0 = 0} {h₁ : f 1 = 1}
    {h₀' : g 0 = 0} {h₁' : g 1 = 1} (h : LeftInverse g f) (x : OrderSpace P) :
    rescale g h₀' h₁' (rescale f h₀ h₁ x) = x := by
  obtain ⟨u, hu⟩ := exists_place x
  conv_lhs => rw [← hu, rescale_place, rescale_place, reparametrize_inverse h]
  exact hu

/-- Move mass towards the greater end of each supporting chain. -/
def motion (P : Type*) [PartialOrder P] : Isotopy (OrderSpace P) := by
  let f (t : I) := rescale (P := P) (shift t) (shift_zero t) (shift_one t)
  let g (t : I) := rescale (P := P) (shift t).symm
    ((shift t).symm_apply_eq.mpr (shift_zero t).symm)
    ((shift t).symm_apply_eq.mpr (shift_one t).symm)
  refine Isotopy.ofMutual f g ?_ ?_ (fun t ↦ rescale_inverse (shift t).symm_apply_apply)
    (fun t ↦ rescale_inverse (shift t).apply_symm_apply) ?_
  · refine continuous_of_finite fun s ↦ ?_
    exact ((isClosedEmbedding_place (suborder s)).continuous.comp (flow ↥s).continuous).congr
      fun p ↦ (rescale_place _ _ _ _ p.2).symm
  · refine continuous_of_finite fun s ↦ ?_
    refine ((isClosedEmbedding_place (suborder s)).continuous.comp
      (flow ↥s).continuous_symm).congr fun p ↦ ?_
    change place (suborder s) (((flow ↥s).map p.1).symm p.2) = g p.1 (place _ p.2)
    dsimp only [g]
    rw [rescale_place]
    apply congrArg (place _)
    exact ((flow ↥s).map p.1).symm_apply_eq.mpr
      (reparametrize_inverse (h₀' := shift_zero p.1) (h₁' := shift_one p.1)
        (shift p.1).apply_symm_apply p.2).symm
  · intro x
    apply WeakRealization.ext
    intro i
    simp only [f, rescale_weight, stepWeight, shift_start, id_eq, add_sub_cancel_left]

theorem motion_place [Fintype Q] (e : Q ↪o P) (t : I) (x : McCord.Realization Q) :
    (motion P).map t (place e x) = place e ((flow Q).map t x) :=
  rescale_place e (shift t) (shift_zero t) (shift_one t) x

/-- At positive time the only possible fixed points are vertices. -/
theorem motion_fixed {t : I} (ht : 0 < t) {x : OrderSpace P} (h : (motion P).map t x = x) :
    ∃ i, x.weight i = 1 := by
  obtain ⟨u, hu⟩ := exists_place x
  have he := motion_place (suborder x.support) t u
  rw [hu, h] at he
  obtain ⟨i, hi⟩ := flow_fixed ht
    ((isClosedEmbedding_place (suborder x.support)).injective (he.symm.trans hu.symm))
  exact ⟨suborder x.support i, (congrArg (fun z : OrderSpace P ↦ z.weight (suborder x.support i))
    hu.symm).trans ((place_weight _ _ _).trans hi)⟩

end TopologyByExample.PL.OrderSpace
