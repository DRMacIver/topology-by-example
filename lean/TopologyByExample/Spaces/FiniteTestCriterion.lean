/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestIntersections
public import TopologyByExample.Spaces.FiniteTestCollisions
public import TopologyByExample.Spaces.FiniteTestTranslate

/-!
# Dense open requirements for complete separation

The countable prescription intersection principle suffices for
Tall's Theorem D.1(b). Its unconditional instance for at most ℵ₁
requirements yields D.1(a), in Open Problems in Topology, page 27.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal

theorem Data.separates_of_intersection {D : Data} (hu : D.Universal)
    {κ : Cardinal.{0}} (hi : #D.I < κ) (h : Box.Intersection D.Y κ) : D.Separates := by
  by_contra hn
  let E (i : D.I) := {A | ¬ D.Reads A i}
  have he (i : D.I) : Box.DenseRequirement (E i) := by
    intro A
    obtain ⟨y, hy, z, hz, hne, hl⟩ := D.fresh hu hn i (A.yc.union A.nc)
    let B : Box D.Y := {
      yes := insert y A.yes
      no := insert z A.no
      yc := A.yc.insert y
      nc := A.nc.insert z
      disjoint := by
        apply disjoint_left.mpr
        rintro x (rfl | hx) (rfl | hx')
        · exact hne rfl
        · exact hy (Or.inr hx')
        · exact hz (Or.inl hx)
        exact disjoint_left.mp A.disjoint hx hx' }
    refine ⟨B, ⟨subset_insert _ _, subset_insert _ _⟩, fun Z hZ hr ↦ ?_⟩
    exact hr y (hZ.1 (mem_insert _ _)) z
      (disjoint_right.mp hZ.2 (mem_insert _ _)) hl
  obtain ⟨A, ha⟩ := h D.I hi E he
  obtain ⟨i, hi⟩ := hu A
  exact ha i hi

variable {X : Type} [TopologicalSpace X] {Y : Set X} {F : Set (Y → Set X)}

theorem separation_of_intersection (hw : Witnesses Y F)
    {κ : Cardinal.{0}} (hf : #F < κ) (h : Box.Intersection Y κ) : Separated Y := by
  have hu : (matrix hw).Universal := captures_answers hw
  exact separated_of_matrix hw (Data.separates_of_intersection hu hf h)

theorem separation_of_small (hw : Witnesses Y F) (hf : #F ≤ ℵ₁) : Separated Y :=
  separation_of_intersection hw (Order.lt_succ_iff.mpr hf) (Box.intersection_aleph_two Y)

/-- At the successor value of the power of the first uncountable
cardinal, even the ordinary obstruction fails. -/
theorem no_obstruction (h : 2 ^ (ℵ₁ : Cardinal.{0}) = Order.succ ℵ₁) :
    ¬ Obstruction (2 ^ (ℵ₁ : Cardinal.{0})) := by
  rintro ⟨X, t, Y, -, -, -, -, -, ⟨F, hf, hw⟩, hn⟩
  rw [h] at hf
  exact hn (separation_of_small hw (Order.lt_succ_iff.mp hf))

end TopologyByExample.FiniteTests
