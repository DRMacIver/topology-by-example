/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeRigidity

/-!
# Exchanging the arguments of a binary construction

The closed-point wedges `X ∨ Y` and `Y ∨ X` are homeomorphic whether or not both spaces have a
closed point. Together with Mathlib's homeomorphisms `X × Y ≃ₜ Y × X` and `X ⊕ Y ≃ₜ Y ⊕ X`, this
turns a law for one order of the arguments into the law for the other.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.ClosedPointWedge

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Without closed points in both summands the wedge has only one point. -/
theorem subsingleton_of_not (h : ¬(HasClosedPoint X ∧ HasClosedPoint Y)) :
    Subsingleton (ClosedPointWedge X Y) := by
  refine ⟨fun a b ↦ ?_⟩
  cases a with
  | ofWedge h' => exact (h h').elim
  | fallback _ =>
    cases b with
    | ofWedge h' => exact (h h').elim
    | fallback _ => rfl

/-- The closed-point wedge does not depend, up to homeomorphism, on the order of its summands. -/
theorem nonempty_homeomorph_exchange :
    Nonempty (ClosedPointWedge X Y ≃ₜ ClosedPointWedge Y X) := by
  by_cases h : HasClosedPoint X ∧ HasClosedPoint Y
  · have := h.1
    have := h.2
    exact ⟨wedgeComm⟩
  · have := subsingleton_of_not h
    have := subsingleton_of_not (X := Y) (Y := X) fun h' ↦ h h'.symm
    let : Inhabited (ClosedPointWedge X Y) := Classical.inhabited_of_nonempty inferInstance
    let : Inhabited (ClosedPointWedge Y X) := Classical.inhabited_of_nonempty inferInstance
    let : Unique (ClosedPointWedge X Y) := Unique.mk' _
    let : Unique (ClosedPointWedge Y X) := Unique.mk' _
    exact ⟨Homeomorph.homeomorphOfUnique _ _⟩

end TopologyByExample.ClosedPointWedge

namespace TopologyByExample

private theorem stabilizers_of_homeomorph {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y)
    (h : ∀ x : X, ∃ f : X ≃ₜ X, f x = x ∧ f ≠ Homeomorph.refl X) (y : Y) :
    ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y := by
  obtain ⟨f, hf, hne⟩ := h (e.symm y)
  refine ⟨(e.symm.trans f).trans e, by simp [hf], fun h' ↦ hne (Homeomorph.ext fun x ↦ ?_)⟩
  have := congrArg (fun g : Y ≃ₜ Y ↦ g (e x)) h'
  simpa using this

/-- Nontrivial point stabilizers are preserved by homeomorphisms, by conjugation. -/
theorem _root_.Homeomorph.nontrivialPointStabilizers_iff {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    (∀ x : X, ∃ f : X ≃ₜ X, f x = x ∧ f ≠ Homeomorph.refl X) ↔
      ∀ y : Y, ∃ f : Y ≃ₜ Y, f y = y ∧ f ≠ Homeomorph.refl Y :=
  ⟨stabilizers_of_homeomorph e, stabilizers_of_homeomorph e.symm⟩

end TopologyByExample
