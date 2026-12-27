/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Requirements

/-!
# Compatibility of edge constraints

A letter records the inequality v(x) ≤ d and the disjunction q ≤ v(x) or q ≤ v(y).
The verification below uses just comparisons among three letters at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

namespace Edges

variable {X : Type u} [LinearOrder X]

/-- Recorded upper bounds at the two ends of an edge cannot both be too small. -/
def Safe (A : Set (Entry X)) : Prop :=
  ∀ r ∈ A, ∀ s ∈ A, ∀ t ∈ A, r.x = s.x → r.y = t.x → r.q ≤ s.d ∨ r.q ≤ t.d

/-- Both names and the bound lie above the current lower limit. -/
def Above (b : X) (A : Set (Entry X)) : Prop :=
  ∀ r ∈ A, b ≤ r.x ∧ b ≤ r.y ∧ b ≤ r.d

/-- At a specified vertex every incident edge is covered by all bounds at its other end. -/
def Incident (v : X) (A : Set (Entry X)) : Prop :=
  ∀ r ∈ A, ∀ s ∈ A, (r.x = v ∧ r.y = s.x ∨ r.x = s.x ∧ r.y = v) → r.q ≤ s.d

/-- Limit on the threshold of an edge whose two names are specified. -/
def Limit (x y q : X) (A : Set (Entry X)) : Prop :=
  ∀ r ∈ A, r.x = x → r.y = y → r.q ≤ q

theorem safe_test : Test (Safe (X := X)) :=
  Test.three (Q := fun r s t : Entry X ↦ r.x = s.x → r.y = t.x → r.q ≤ s.d ∨ r.q ≤ t.d)
    (.imp (.eq (.a .x) (.b .x)) (.imp (.eq (.a .y) (.c .x))
      (.or (.le (.a .q) (.b .d)) (.le (.a .q) (.c .d)))))

theorem above_test (b : X) : Test (Above b) :=
  Test.one (Q := fun r : Entry X ↦ b ≤ r.x ∧ b ≤ r.y ∧ b ≤ r.d)
    (.and (.le (.a (.param b)) (.a .x))
      (.and (.le (.a (.param b)) (.a .y)) (.le (.a (.param b)) (.a .d))))

theorem incident_test (v : X) : Test (Incident v) :=
  Test.two (Q := fun r s : Entry X ↦ (r.x = v ∧ r.y = s.x ∨ r.x = s.x ∧ r.y = v) → r.q ≤ s.d)
    (.imp (.or (.and (.eq (.a .x) (.a (.param v))) (.eq (.a .y) (.b .x)))
      (.and (.eq (.a .x) (.b .x)) (.eq (.a .y) (.a (.param v))))) (.le (.a .q) (.b .d)))

theorem limit_test (x y q : X) : Test (Limit x y q) :=
  Test.one (Q := fun r : Entry X ↦ r.x = x → r.y = y → r.q ≤ q)
    (.imp (.eq (.a .x) (.a (.param x))) (.imp (.eq (.a .y) (.a (.param y)))
      (.le (.a .q) (.a (.param q)))))

variable {I : Type u} [LinearOrder I]

/-- Invariants for a word at stage m. -/
structure Ready (b : I → X) (q : I → I → X) (m : I) (A : Set (Entry X)) : Prop where
  /-- Consistency of all the bounds. -/
  safe : Safe A
  /-- Names of future vertices have not appeared. -/
  above : Above (b m) A
  /-- Allow arbitrary subsequent bounds on named vertices. -/
  incident : ∀ i ≤ m, Incident (b i) A
  /-- Respect the designated thresholds. -/
  lim : ∀ i ≤ m, ∀ j ≤ m, Limit (b i) (b j) (q i j) A

theorem requirements {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (b : I → X) (q : I → I → X) (m : I) (hm : #(Iic m) < κ) :
    Requirements κ (Ready b q m) := by
  have h₂ : #(Iic m × Iic m) < κ := by
    simpa only [mk_prod, lift_id] using (mul_lt_of_lt hκ hm hm)
  have h := (safe_test (X := X)).requirements hκ |>.and hκ <|
    ((above_test (b m)).requirements hκ).and hκ <|
    (Requirements.all hm (fun i ↦ Incident (b i)) (fun _ ↦ incident_test _)).and hκ
      (Requirements.all h₂ (fun z ↦ Limit (b z.1) (b z.2) (q z.1 z.2)) (fun _ ↦ limit_test _ _ _))
  obtain ⟨S, hs, ht, h⟩ := h
  refine ⟨S, hs, ht, fun A ↦ ?_⟩
  refine Iff.trans ?_ (h A)
  constructor
  · intro hx
    exact ⟨hx.safe, hx.above, fun i ↦ hx.incident i.val i.property,
      fun z ↦ hx.lim z.1.val z.1.property z.2.val z.2.property⟩
  rintro ⟨h₁, ha, hi, hl⟩
  exact ⟨h₁, ha, fun i h ↦ hi ⟨i, h⟩, fun i h j k ↦ hl (⟨i, h⟩, ⟨j, k⟩)⟩

end Edges

end TopologyByExample.CofinalitySpectrum
