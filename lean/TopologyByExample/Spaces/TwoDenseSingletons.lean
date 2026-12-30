/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Tactic.DeriveFintype

/-!
# Two dense singletons and two closed points

Each nonempty open set contains the two generic points. Interchanging the generic
points and the closed points simultaneously leaves no fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.TwoDenseSingletons

/-- The four points, distinguished by their roles and a Boolean label. -/
inductive Space
  /-- One of the two generic points. -/
  | generic (b : Bool)
  /-- One of the two closed points. -/
  | endpoint (b : Bool)
  deriving Fintype

open Space

instance : Nontrivial Space := ⟨generic false, endpoint false, by intro h; cases h⟩

/-- The two pairs account for the whole space. -/
theorem cardinality : Cardinal.mk Space = 4 := by
  rw [Cardinal.mk_fintype, show Fintype.card Space = 4 by decide]
  norm_num

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∀ b, generic b ∈ U
  isOpen_univ _ _ _ := trivial
  isOpen_inter _ _ hu hv x hx b := ⟨hu x hx.1 b, hv x hx.2 b⟩
  isOpen_sUnion s hs _ hx b := by
    obtain ⟨U, hu, hx⟩ := hx
    exact ⟨U, hu, hs U hu _ hx b⟩

/-- Each generic point belongs to every nonempty open set. -/
theorem specializes_all (b : Bool) (x : Space) : generic b ⤳ x :=
  specializes_iff_forall_open.mpr fun _ hu hx ↦ hu _ hx b

instance : HasGenericPoint Space := ⟨generic false, specializes_all false⟩

/-- Removing either endpoint leaves an open set. -/
theorem closed_endpoint (b : Bool) : IsClosed ({endpoint b} : Set Space) := by
  rw [← isOpen_compl_iff]
  intro _ _ _ h
  cases (show generic _ = endpoint b from h)

instance : HasClosedPoint Space := ⟨endpoint false, closed_endpoint false⟩

private def flip : Space → Space
  | generic b => generic (!b)
  | endpoint b => endpoint (!b)

private theorem flip_involutive : Function.Involutive flip := by
  rintro (b | b) <;> cases b <;> rfl

private theorem continuous_flip : Continuous flip := by
  rw [continuous_def]
  exact fun _ hu x hx b ↦ hu (flip x) hx (!b)

/-- Interchanging both pairs at once moves all four points. -/
theorem not_homeomorphismFixedPointProperty : ¬ HomeomorphismFixedPointProperty Space := by
  let e : Space ≃ₜ Space :=
    { toFun := flip
      invFun := flip
      left_inv := flip_involutive
      right_inv := flip_involutive
      continuous_toFun := continuous_flip
      continuous_invFun := continuous_flip }
  intro h
  obtain ⟨x, hx⟩ := h.out e
  change flip x = x at hx
  rcases x with b | b <;> cases b <;> cases hx

end TopologyByExample.TwoDenseSingletons
