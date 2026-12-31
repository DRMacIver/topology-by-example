/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Compact neighbourhoods indexed by a well-order

A neighbourhood at a point is obtained by removing finitely many
earlier sets from its own set. Local agreement makes every set in
the system clopen. An obstruction to countable tightness at infinity
would give an uncountable triangular array of incidences.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.DowCompacta

open Set

variable {X : Type} [LinearOrder X] {U : X → Set X}

/-- The sets in a finite family cover the point. -/
def Covered (U : X → Set X) (F : Finset X) (x : X) : Prop := ∃ y ∈ F, x ∈ U y

/-- A family of countable neighbourhoods with finite control of their intersections. -/
structure Pattern (U : X → Set X) : Prop where
  /-- Each point belongs to its set. -/
  self (x) : x ∈ U x
  /-- No later point is included. -/
  earlier {x y} : x ∈ U y → x ≤ y
  /-- The sets are countable. -/
  small (x) : (U x).Countable
  /-- Outside finitely many earlier sets the whole neighbourhood agrees with its centre. -/
  agree (x y) : ∃ F : Finset X, (∀ z ∈ F, z < x) ∧
    ∀ t ∈ U x, ¬ Covered U F t → (t ∈ U y ↔ x ∈ U y)
  /-- Each countably infinite set has infinitely many points in one neighbourhood. -/
  capture (D : Set X) : D.Countable → D.Infinite → ∃ y, (D ∩ U y).Infinite
  /-- There is no uncountable sequence separated from its initial segments by finite covers. -/
  avoid (x : OmegaOne → X) (F : OmegaOne → Finset X) :
    (∀ i, ¬ Covered U (F i) (x i)) → (∀ i j, i < j → Covered U (F j) (x i)) → False

/-- Existence of a pattern on an uncountable well-ordered set. -/
def Principle : Prop :=
  ∃ (X : Type) (_ : LinearOrder X) (_ : WellFoundedLT X) (_ : Uncountable X)
    (U : X → Set X), Pattern U

/-- Every set escaping finite covers contains a countable set escaping finite covers. -/
theorem Pattern.countable_escape (h : Pattern U) {A : Set X}
    (ha : ∀ F : Finset X, ∃ x ∈ A, ¬ Covered U F x) :
    ∃ D ⊆ A, D.Countable ∧ ∀ F : Finset X, ∃ x ∈ D, ¬ Covered U F x := by
  by_contra! hf
  have step (i : OmegaOne) (prev : ∀ j < i, A × Finset X) :
      ∃ p : A × Finset X, ¬ Covered U p.2 p.1 ∧
        ∀ j (hj : j < i), Covered U p.2 (prev j hj).1 := by
    have := (OmegaOne.countable_Iio i).to_subtype
    let f : Iio i → X := fun j ↦ (prev j j.property).1
    obtain ⟨F, hF⟩ := hf (range f) (range_subset_iff.mpr fun j ↦ (prev j j.property).1.property)
      (countable_range _)
    obtain ⟨x, hx, hn⟩ := ha F
    exact ⟨(⟨x, hx⟩, F), hn, fun j hj ↦ hF _ (mem_range_self (f := f) ⟨j, hj⟩)⟩
  let p : OmegaOne → A × Finset X := wellFounded_lt.fix fun i prev ↦ (step i prev).choose
  have hp (i : OmegaOne) :
      ¬ Covered U (p i).2 (p i).1 ∧ ∀ j < i, Covered U (p i).2 (p j).1 := by
    have hfix : p i = (step i fun j _ ↦ p j).choose := wellFounded_lt.fix_eq _ i
    rw [hfix]
    exact (step i fun j _ ↦ p j).choose_spec
  exact h.avoid (fun i ↦ (p i).1) (fun i ↦ (p i).2) (fun i ↦ (hp i).1)
    (fun i j hij ↦ (hp j).2 i hij)

end TopologyByExample.DowCompacta
