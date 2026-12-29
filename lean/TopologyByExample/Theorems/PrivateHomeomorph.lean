/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension

/-!
# Restricting homeomorphisms of a private extension

The original points are exactly the nonisolated points. Every homeomorphism therefore
restricts to the base. When the base is T₀, the projection commutes with restriction,
so an automorphism over the identity can only swap leaves in each pair.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PrivateExtension

variable {X : Type*} [TopologicalSpace X]

private theorem maps_base (e : PrivateExtension X ≃ₜ PrivateExtension X) (x : X) :
    base (proj (e (base x))) = e (base x) := by
  cases he : e (base x) with
  | base _ => rfl
  | leaf y i =>
    have h : IsOpen ({base x} : Set (PrivateExtension X)) := by
      rw [← e.isOpen_image, image_singleton, he]
      exact open_leaf y i
    cases h.2 x rfl true

/-- Restricting the inverse undoes the restriction of the original map. -/
theorem restrict_inverse (e : PrivateExtension X ≃ₜ PrivateExtension X) (x : X) :
    proj (e.symm (base (proj (e (base x))))) = x := by
  rw [maps_base, e.symm_apply_apply]
  rfl

/-- Restrict a homeomorphism of the extension to the original space. -/
@[expose] def restrictHomeomorph (e : PrivateExtension X ≃ₜ PrivateExtension X) : X ≃ₜ X where
  toFun x := proj (e (base x))
  invFun x := proj (e.symm (base x))
  left_inv := restrict_inverse e
  right_inv := restrict_inverse e.symm
  continuous_toFun := continuous_proj.comp (e.continuous.comp embedding.continuous)
  continuous_invFun := continuous_proj.comp (e.symm.continuous.comp embedding.continuous)

/-- Restriction agrees with the original map on the embedded base. -/
theorem base_restrict (e : PrivateExtension X ≃ₜ PrivateExtension X) (x : X) :
    base (restrictHomeomorph e x) = e (base x) :=
  maps_base e x

/-- Over a T₀ base, projection intertwines each homeomorphism with its restriction. -/
theorem project_restrict [T0Space X] (e : PrivateExtension X ≃ₜ PrivateExtension X)
    (z : PrivateExtension X) : proj (e z) = restrictHomeomorph e (proj z) := by
  have step (g : PrivateExtension X ≃ₜ PrivateExtension X) (w : PrivateExtension X) :
      proj (g w) ⤳ restrictHomeomorph g (proj w) :=
    ((specializes_base w).map g.continuous).map continuous_proj
  have back := (step e.symm (e z)).map (restrictHomeomorph e).continuous
  rw [e.symm_apply_apply] at back
  change _ ⤳ restrictHomeomorph e ((restrictHomeomorph e).symm (proj (e z))) at back
  rw [Homeomorph.apply_symm_apply] at back
  exact inseparable_iff_eq.mp ((step e z).antisymm back)

private theorem other_leaf [T0Space X] (e : PrivateExtension X ≃ₜ PrivateExtension X)
    (fix : ∀ x, e (base x) = base x)
    (x : X) (i : Bool) (h : e (leaf x i) ≠ leaf x i) : e (leaf x i) = leaf x (!i) := by
  have he : proj (e (leaf x i)) = x := by
    rw [project_restrict]
    change proj (e (base x)) = x
    rw [fix]
    rfl
  cases hm : e (leaf x i) with
  | base y =>
    rw [← fix y] at hm
    cases e.injective hm
  | leaf y j =>
    rw [hm] at he h
    change y = x at he
    subst y
    cases i <;> cases j <;> first | rfl | exact (h rfl).elim

/-- A homeomorphism fixing a T₀ base pointwise acts by independent swaps of leaf pairs. -/
theorem symm_eq_of_fix [T0Space X] (e : PrivateExtension X ≃ₜ PrivateExtension X)
    (fix : ∀ x, e (base x) = base x) : e.symm = e := by
  have back (x : X) : e.symm (base x) = base x := e.symm_apply_eq.mpr (fix x).symm
  ext z
  cases z with
  | base x => rw [fix, back]
  | leaf x i =>
    by_cases h : e (leaf x i) = leaf x i
    · exact (e.symm_apply_eq.mpr h.symm).trans h.symm
    have hn : e.symm (leaf x i) ≠ leaf x i := fun he ↦ h (e.symm_apply_eq.mp he).symm
    exact (other_leaf e.symm back x i hn).trans (other_leaf e fix x i h).symm

end TopologyByExample.PrivateExtension
