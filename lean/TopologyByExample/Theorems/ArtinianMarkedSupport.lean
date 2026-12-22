/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianLevelModels
public import TopologyByExample.Theorems.ArtinianEndSplit
import all TopologyByExample.Theorems.ArtinianEndActions
import TopologyByExample.Theorems.SumRigidSeparation

/-!
# Moving every point moved by some homeomorphism

Combine motions of two summands, retaining the property that
their fixed points are fixed by every symmetry. For successive
finite levels a single rotation can move the whole level.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]


open ArtinianEnds HomeoGroups

/-- Combine two motions of Artinian spaces in their ordered sum.
The two fixed sets embed as complementary parts of the new fixed set. -/
theorem ordered_motion [ArtinianSpace X] [ArtinianSpace Y]
    (f : X ≃ₜ X) (g : Y ≃ₜ Y)
    (hf : ∀ d : X ≃ₜ X, ∀ x, f x = x → d x = x)
    (hg : ∀ e : Y ≃ₜ Y, ∀ y, g y = y → e y = y) :
    ∃ h : End X Y ≃ₜ End X Y, (∀ d : End X Y ≃ₜ End X Y, ∀ z, h z = z → d z = z) ∧
      (∀ x, h (End.low x) = End.low (f x)) ∧ (∀ y, h (End.high y) = End.high (g y)) ∧
      ({z | h z = z}.Finite ↔ {x | f x = x}.Finite ∧ {y | g y = y}.Finite) := by
  refine ⟨End.combine f g, ?_, fun _ ↦ rfl, fun _ ↦ rfl, ?_⟩
  · intro d
    obtain ⟨u, v, rfl⟩ := End.split d
    rintro (x | y) he
    · exact congrArg End.low (hf u x (End.low.inj he))
    exact congrArg End.high (hg v y (End.high.inj he))
  constructor
  · intro h
    have h₁ (x x' : X) (hx : (End.low x : End X Y) = End.low x') : x = x' := End.low.inj hx
    have h₂ (y y' : Y) (hy : (End.high y : End X Y) = End.high y') : y = y' := End.high.inj hy
    exact ⟨(h.preimage (show Injective End.low from fun _ _ ↦ h₁ _ _).injOn).subset
      (fun _ he ↦ congrArg End.low he),
      (h.preimage (show Injective End.high from fun _ _ ↦ h₂ _ _).injOn).subset
      (fun _ he ↦ congrArg End.high he)⟩
  rintro ⟨hx, hy⟩
  apply ((hx.image End.low).union (hy.image End.high)).subset
  rintro (x | y) he
  · exact Or.inl ⟨x, End.low.inj he, rfl⟩
  exact Or.inr ⟨y, End.high.inj he, rfl⟩

/-- Add a smaller rigid summand without introducing new movable points. -/
theorem disjoint_motion [PreconnectedSpace X] [RigidSpace Y]
    (h : ∀ f : X → Y, ¬ Injective f) (f : X ≃ₜ X)
    (hf : ∀ d : X ≃ₜ X, ∀ x, f x = x → d x = x) :
    ∃ g : X ⊕ Y ≃ₜ X ⊕ Y, (∀ d : X ⊕ Y ≃ₜ X ⊕ Y, ∀ z, g z = z → d z = z) ∧
      (∀ x, g (.inl x) = .inl (f x)) ∧ (∀ y, g (.inr y) = .inr y) ∧
      ({x | f x = x}.Finite → Finite Y → {z | g z = z}.Finite) := by
  refine ⟨f.sumCongr (Homeomorph.refl Y), ?_, fun _ ↦ rfl, fun _ ↦ rfl, ?_⟩
  · intro d
    obtain ⟨u, v, rfl⟩ := sum_exists_sumCongr_of_inv
      (image_range_inl_eq_of_forall_not_isClopen fun k hk _ ↦ h k hk.injective) d
    rw [RigidSpace.out v]
    rintro (x | y) he
    · exact congrArg Sum.inl (hf u x (Sum.inl.inj he))
    rfl
  intro hx _
  apply ((hx.image Sum.inl).union (finite_range Sum.inr)).subset
  rintro (x | y) he
  · exact Or.inl ⟨x, Sum.inl.inj he, rfl⟩
  exact Or.inr (mem_range_self _)

private theorem rotates {a : Bool} {n : ℕ} (x : ChainCycle a n) : ChainCycle.rotate x ≠ x := by
  have h (i : ZMod (n + 3)) : i + 1 ≠ i := by
    have : Fact (1 < n + 3) := ⟨by omega⟩
    exact fun he ↦ one_ne_zero (add_left_cancel (he.trans (add_zero _).symm))
  cases x with
  | foot i => exact fun he ↦ h i (ChainCycle.foot.inj he)
  | middle i => exact fun he ↦ h i (ChainCycle.middle.inj he)
  | head i => exact fun he ↦ h i (ChainCycle.head.inj he)

/-- The simultaneous rotations on the levels have no fixed points. -/
theorem levels_motion (a t : Bool) :
    ¬HomeomorphismFixedPointProperty (Levels (ChainCycle.blocks a t)) := by
  intro h
  let r : ∀ i, ChainCycle.blocks a t i ≃o ChainCycle.blocks a t i := fun _ ↦ ChainCycle.rotate
  obtain ⟨⟨i, x⟩, hx⟩ := h.out (Levels.act r)
  exact rotates x (Levels.point_injective (A := ChainCycle.blocks a t) i hx)

end TopologyByExample.MarkedFibres.Moving
