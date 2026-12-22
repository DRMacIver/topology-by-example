/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.RigidT0
import Mathlib.Data.Fintype.EquivFin

/-!
# Homeomorphisms of a finite space times an infinite rigid chain

A vertical interval is totally ordered by specialization. The opposite
corners of a genuine rectangle cannot have this property, so the image
of any vertical line lies entirely on one coordinate line. Only the
vertical lines are infinite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Function

namespace TopologyByExample.RigidChainProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [T0Space X] [T0Space Y]

/-- A vertical interval in a linearly ordered principal open cannot map to a
rectangle with distinct opposite coordinates. -/
theorem share_coordinate_of_specializes (e : X × Y ≃ₜ X × Y)
    (x : X) {y z : Y} (h : y ⤳ z)
    (linear : ∀ p q : Y, p ⤳ z → q ⤳ z → p ⤳ q ∨ q ⤳ p) :
    (e (x, y)).1 = (e (x, z)).1 ∨ (e (x, y)).2 = (e (x, z)).2 := by
  let a := e (x, y)
  let b := e (x, z)
  have hab : a ⤳ b := (specializes_prod.mpr ⟨specializes_rfl, h⟩).map e.continuous
  obtain ⟨h₁, h₂⟩ := specializes_prod.mp hab
  have aux (p : X × Y) (hp : a ⤳ p) (hq : p ⤳ b) : (e.symm p).1 = x := by
    have hy : (x, y) ⤳ e.symm p := by simpa [a] using hp.map e.symm.continuous
    have hz : e.symm p ⤳ (x, z) := by simpa [b] using hq.map e.symm.continuous
    exact ((specializes_prod.mp hz).1.antisymm (specializes_prod.mp hy).1).eq
  let u := (a.1, b.2)
  let v := (b.1, a.2)
  have hu : (e.symm u).1 = x :=
    aux u (specializes_prod.mpr ⟨specializes_rfl, h₂⟩)
      (specializes_prod.mpr ⟨h₁, specializes_rfl⟩)
  have hv : (e.symm v).1 = x :=
    aux v (specializes_prod.mpr ⟨h₁, specializes_rfl⟩)
      (specializes_prod.mpr ⟨specializes_rfl, h₂⟩)
  have he : (e.symm u).1 = (e.symm v).1 := hu.trans hv.symm
  have below (p : X × Y) (hp : p ⤳ b) : (e.symm p).2 ⤳ z := by
    have hp' : e.symm p ⤳ (x, z) := by simpa [b] using hp.map e.symm.continuous
    exact (specializes_prod.mp hp').2
  rcases linear _ _ (below u (specializes_prod.mpr ⟨h₁, specializes_rfl⟩))
      (below v (specializes_prod.mpr ⟨specializes_rfl, h₂⟩)) with huv | hvu
  · have h' : e.symm u ⤳ e.symm v := specializes_prod.mpr ⟨he ▸ specializes_rfl, huv⟩
    have h'' : u ⤳ v := by simpa using h'.map e.continuous
    exact Or.inr (h₂.antisymm (specializes_prod.mp h'').2).eq
  · have h' : e.symm v ⤳ e.symm u := specializes_prod.mpr ⟨he ▸ specializes_rfl, hvu⟩
    have h'' : v ⤳ u := by simpa using h'.map e.continuous
    exact Or.inl (h₁.antisymm (specializes_prod.mp h'').1).eq

variable [HereditarilyConnectedSpace Y]

private theorem share_coordinate (e : X × Y ≃ₜ X × Y) (x : X) (y z : Y) :
    (e (x, y)).1 = (e (x, z)).1 ∨ (e (x, y)).2 = (e (x, z)).2 := by
  rcases HereditarilyConnectedSpace.specializes_or_specializes y z with h | h
  · exact share_coordinate_of_specializes e x h
      fun p q _ _ ↦ HereditarilyConnectedSpace.specializes_or_specializes p q
  · exact (share_coordinate_of_specializes e x h
      fun p q _ _ ↦ HereditarilyConnectedSpace.specializes_or_specializes p q).imp Eq.symm Eq.symm

variable [Finite X] [Infinite Y]

/-- All points in the same vertical line still have the same first coordinate. -/
theorem first (e : X × Y ≃ₜ X × Y) (x : X) (y z : Y) :
    (e (x, y)).1 = (e (x, z)).1 := by
  by_contra h
  have hyz := (share_coordinate e x y z).resolve_left h
  have same (t : Y) : (e (x, t)).2 = (e (x, z)).2 := by
    rcases share_coordinate e x t z with ht | ht
    · exact ((share_coordinate e x t y).resolve_left
        fun hu ↦ h (hu.symm.trans ht)).trans hyz
    · exact ht
  apply not_injective_infinite_finite (fun t : Y ↦ (e (x, t)).1)
  intro u v huv
  exact congrArg Prod.snd (e.injective (Prod.ext huv ((same u).trans (same v).symm)))

/-- Preservation of every vertical line as a set of constant first coordinate. -/
@[expose] def PreservesLines (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ (e : X × Y ≃ₜ X × Y) (x : X) (y z : Y), (e (x, y)).1 = (e (x, z)).1

/-- The induced permutation of vertical lines is a homeomorphism of the first factor. -/
@[expose] noncomputable def baseOfLines (lines : PreservesLines X Y)
    (e : X × Y ≃ₜ X × Y) (y : Y) : X ≃ₜ X where
  toFun x := (e (x, y)).1
  invFun x := (e.symm (x, y)).1
  left_inv x := by simpa using lines e.symm (e (x, y)).1 y (e (x, y)).2
  right_inv x := by simpa using lines e (e.symm (x, y)).1 y (e.symm (x, y)).2
  continuous_toFun := (e.continuous.comp (continuous_id.prodMk continuous_const)).fst
  continuous_invFun := (e.symm.continuous.comp (continuous_id.prodMk continuous_const)).fst

/-- On each vertical line the second coordinate gives a homeomorphism of the second factor. -/
@[expose] noncomputable def fibreOfLines (lines : PreservesLines X Y)
    (e : X × Y ≃ₜ X × Y) (x : X) (y : Y) : Y ≃ₜ Y where
  toFun z := (e (x, z)).2
  invFun z := (e.symm ((e (x, y)).1, z)).2
  left_inv z := by rw [lines e x y z]; simp
  right_inv z := by
    have he : (e.symm ((e (x, y)).1, z)).1 = x := by
      simpa using lines e.symm (e (x, y)).1 z (e (x, y)).2
    have eq : (x, (e.symm ((e (x, y)).1, z)).2) = e.symm ((e (x, y)).1, z) :=
      Prod.ext he.symm rfl
    exact congrArg Prod.snd ((congrArg e eq).trans (e.apply_symm_apply _))
  continuous_toFun := (e.continuous.comp (continuous_const.prodMk continuous_id)).snd
  continuous_invFun := (e.symm.continuous.comp (continuous_const.prodMk continuous_id)).snd

variable [RigidSpace Y]

/-- An infinite rigid chain contributes no new automorphisms to a finite T₀ space. -/
theorem split (e : X × Y ≃ₜ X × Y) :
    ∃ f : X ≃ₜ X, e = f.prodCongr (Homeomorph.refl Y) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  refine ⟨baseOfLines first e y, Homeomorph.ext ?_⟩
  rintro ⟨x, z⟩
  exact Prod.ext (first e x z y)
    (congrArg (fun h : Y ≃ₜ Y ↦ h z) (RigidSpace.out (fibreOfLines first e x y)))

end TopologyByExample.RigidChainProduct

namespace TopologyByExample.RigidChainProduct

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every point is fixed by some nonidentity homeomorphism. -/
abbrev Stabilizers (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X

/-- Nontrivial stabilizers in one factor suffice for nontrivial stabilizers in a product. -/
theorem stabilizers (h : Stabilizers X) : Stabilizers (X × Y) := by
  rintro ⟨x, y⟩
  obtain ⟨f, hf, hn⟩ := h x
  refine ⟨f.prodCongr (Homeomorph.refl Y), Prod.ext hf rfl, fun he ↦ hn ?_⟩
  exact Homeomorph.ext fun z ↦ congrArg (fun g : X × Y ≃ₜ X × Y ↦ (g (z, y)).1) he

/-- An implication for a finite T₀ first factor and an infinite rigid chain. -/
abbrev Guard (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (A B : Prop) : Prop :=
  Finite X → T0Space X → HereditarilyConnectedSpace Y → RigidSpace Y → A → Finite Y ∨ B

private theorem guard {A B : Prop}
    (h : ∀ [Finite X] [T0Space X] [HereditarilyConnectedSpace Y] [RigidSpace Y]
      [T0Space Y] [Infinite Y], A → B) : Guard X Y A B := by
  intro _ _ _ _ ha
  have : T0Space Y := RigidT0.t0Space_of_rigidSpace
  cases finite_or_infinite Y with
  | inl hfin => exact Or.inl hfin
  | inr hinf => exact Or.inr (h ha)

/-- The actions on the finite factor determine the group and stabilizers of the product. -/
theorem laws :
    Guard X Y (FiniteHomeomorphismGroup X) (FiniteHomeomorphismGroup (X × Y)) ∧
    Guard X Y (RigidSpace X) (RigidSpace (X × Y)) ∧
    Guard X Y (AbelianHomeomorphismGroup X) (AbelianHomeomorphismGroup (X × Y)) ∧
    Guard X Y (HomeomorphismFixedPointProperty X) (HomeomorphismFixedPointProperty (X × Y)) ∧
    Guard X Y (Stabilizers (X × Y)) (Stabilizers X) := by
  refine ⟨guard ?_, guard ?_, guard ?_, guard ?_, guard ?_⟩
  · intro _ _ _ _ _ _ h
    have := h.out
    exact ⟨Finite.of_surjective (fun f : X ≃ₜ X ↦ f.prodCongr (Homeomorph.refl Y))
      (fun e ↦ (split e).imp fun _ he ↦ he.symm)⟩
  · intro _ _ _ _ _ _ h
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, rfl⟩ := split e
    rw [h.out f]
    rfl
  · intro _ _ _ _ _ _ h
    refine ⟨fun e d ↦ ?_⟩
    obtain ⟨f, rfl⟩ := split e
    obtain ⟨g, rfl⟩ := split d
    exact Homeomorph.ext fun p ↦ Prod.ext
      (congrArg (fun k : X ≃ₜ X ↦ k p.1) (h.out f g)) rfl
  · intro _ _ _ _ _ _ h
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, rfl⟩ := split e
    obtain ⟨x, hx⟩ := h.out f
    exact ⟨(x, Classical.arbitrary Y), Prod.ext hx rfl⟩
  · intro _ _ _ _ _ _ h x
    obtain ⟨e, he, hn⟩ := h (x, Classical.arbitrary Y)
    obtain ⟨f, rfl⟩ := split e
    refine ⟨f, congrArg Prod.fst he, fun hf ↦ hn ?_⟩
    rw [hf]
    rfl

end TopologyByExample.RigidChainProduct
