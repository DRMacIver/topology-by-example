/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Cover
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# The order of a cover contraction

Identifying the two endpoints of a cover adds exactly the comparisons from the
lower ideal of the upper endpoint to the upper filter of the lower endpoint.
This gives a formula for every inverse principal ideal of the quotient map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.FinitePoset

variable {α : Type*} [PartialOrder α] {a b : α}

/-- The underlying type of the quotient by identifying a lower endpoint with
the upper endpoint that covers it. The lower endpoint is retained. -/
def CoverContraction (_ : a ⋖ b) := {x : α // x ≠ b}

namespace CoverContraction

variable (h : a ⋖ b)

/-- The original vertex represented by a vertex of the contraction. -/
def vertex (x : CoverContraction h) : α := x.val

theorem vertex_ne (x : CoverContraction h) : x.vertex ≠ b := x.property

theorem vertex_injective : Function.Injective (vertex (h := h)) := fun _ _ e ↦ Subtype.ext e

instance : PartialOrder (CoverContraction h) where
  le x y := x.vertex ≤ y.vertex ∨ x.vertex ≤ b ∧ a ≤ y.vertex
  le_refl x := Or.inl le_rfl
  le_trans x y z hxy hyz := by
    rcases hxy with hxy | ⟨hxb, hay⟩ <;> rcases hyz with hyz | ⟨hyb, haz⟩
    · exact Or.inl (hxy.trans hyz)
    · exact Or.inr ⟨hxy.trans hyb, haz⟩
    · exact Or.inr ⟨hxb, hay.trans hyz⟩
    · exact Or.inr ⟨hxb, haz⟩
  le_antisymm x y hxy hyx := by
    apply vertex_injective h
    have low (z : CoverContraction h) (hz : a ≤ z.vertex) (hzb : z.vertex ≤ b) :
        z.vertex = a := by
      by_contra hne
      exact h.2 (lt_of_le_of_ne hz (Ne.symm hne)) (lt_of_le_of_ne hzb (vertex_ne h z))
    rcases hxy with hxy | ⟨hxb, hay⟩ <;> rcases hyx with hyx | ⟨hyb, hax⟩
    · exact hxy.antisymm hyx
    · exact (low x hax (hxy.trans hyb)).trans (low y (hax.trans hxy) hyb).symm
    · exact (low x (hay.trans hyx) hxb).trans (low y hay (hyx.trans hxb)).symm
    · exact (low x hax hxb).trans (low y hay hyb).symm

/-- The underlying relation of the cover contraction. -/
theorem le_iff (x y : CoverContraction h) :
    x ≤ y ↔ x.vertex ≤ y.vertex ∨ x.vertex ≤ b ∧ a ≤ y.vertex := Iff.rfl

/-- The quotient map of a cover contraction sends the upper endpoint to the lower endpoint. -/
noncomputable def project (x : α) : CoverContraction h := by
  classical
  exact if hx : x = b then ⟨a, h.lt.ne⟩ else ⟨x, hx⟩

@[simp]
theorem vertex_project_upper : (project h b).vertex = a := by
  classical
  simp [project, vertex]

@[simp]
theorem vertex_project_of_ne {x : α} (hx : x ≠ b) : (project h x).vertex = x := by
  classical
  simp [project, vertex, hx]

theorem project_surjective : Function.Surjective (project h) := by
  intro x
  exact ⟨x.vertex, vertex_injective h (vertex_project_of_ne h (vertex_ne h x))⟩

/-- Membership in an inverse lower ideal of the quotient map, written in the
order of the original poset. -/
theorem project_le_iff (x : α) (y : CoverContraction h) :
    project h x ≤ y ↔ x ≤ y.vertex ∨ x ≤ b ∧ a ≤ y.vertex := by
  rw [le_iff]
  by_cases hx : x = b
  · subst x
    rw [vertex_project_upper]
    constructor
    · exact fun hy ↦ Or.inr ⟨le_rfl, hy.elim id And.right⟩
    · exact fun hy ↦ Or.inl (hy.elim (fun hby ↦ h.le.trans hby) And.right)
  · rw [vertex_project_of_ne h hx]

theorem monotone_project : Monotone (project h) := by
  intro x y hxy
  rw [project_le_iff]
  by_cases hy : y = b
  · exact Or.inr ⟨hy ▸ hxy, by simp [hy]⟩
  · exact Or.inl (by simpa [hy] using hxy)

/-- The inverse lower ideal of the merged point is the principal lower ideal of the
upper endpoint. -/
theorem preimage_Iic_project_upper :
    project h ⁻¹' Iic (project h b) = Iic b := by
  ext x
  simp only [mem_preimage, mem_Iic, project_le_iff, vertex_project_upper]
  exact ⟨fun hx ↦ hx.elim (fun hxa ↦ hxa.trans h.le) And.left,
    fun hxb ↦ Or.inr ⟨hxb, le_rfl⟩⟩

/-- If the lower endpoint does not lie below a retained vertex, the inverse ideal
is the original principal lower ideal of that vertex. -/
theorem preimage_Iic_of_not_le {y : CoverContraction h} (hy : ¬ a ≤ y.vertex) :
    project h ⁻¹' Iic y = Iic y.vertex := by
  ext x
  simp [project_le_iff, hy]

/-- For a retained vertex above the lower endpoint, the inverse ideal is a union
of two principal lower ideals in the original order. -/
theorem preimage_Iic_of_le {y : CoverContraction h} (hy : a ≤ y.vertex) :
    project h ⁻¹' Iic y = Iic y.vertex ∪ Iic b := by
  ext x
  simp [project_le_iff, hy]

/-- If the upper endpoint already lies below a retained vertex, its inverse ideal
is unchanged. -/
theorem preimage_Iic_of_upper_le {y : CoverContraction h} (hy : b ≤ y.vertex) :
    project h ⁻¹' Iic y = Iic y.vertex := by
  rw [preimage_Iic_of_le h (h.le.trans hy), union_eq_left.mpr (Iic_subset_Iic.mpr hy)]

/-- Membership in an inverse upper filter of the quotient map. -/
theorem le_project_iff (x : α) (y : CoverContraction h) :
    y ≤ project h x ↔ y.vertex ≤ x ∨ y.vertex ≤ b ∧ a ≤ x := by
  rw [le_iff]
  by_cases hx : x = b
  · subst x
    rw [vertex_project_upper]
    constructor
    · exact fun hy ↦ Or.inl (hy.elim (fun hya ↦ hya.trans h.le) And.left)
    · exact fun hy ↦ Or.inr ⟨hy.elim id And.left, le_rfl⟩
  · rw [vertex_project_of_ne h hx]

/-- The inverse upper filter of the merged point is principal. -/
theorem preimage_Ici_project_upper :
    project h ⁻¹' Ici (project h b) = Ici a := by
  ext x
  simp [le_project_iff]

/-- A retained vertex outside the lower ideal of the upper endpoint has
its original inverse upper filter. -/
theorem preimage_Ici_of_not_le {y : CoverContraction h} (hy : ¬ y.vertex ≤ b) :
    project h ⁻¹' Ici y = Ici y.vertex := by
  ext x
  simp [le_project_iff, hy]

/-- A retained vertex below the upper endpoint has an inverse upper filter
given by a union of two principal filters. -/
theorem preimage_Ici_of_le {y : CoverContraction h} (hy : y.vertex ≤ b) :
    project h ⁻¹' Ici y = Ici y.vertex ∪ Ici a := by
  ext x
  simp [le_project_iff, hy]

/-- If a retained vertex already lies below the lower endpoint, its
inverse upper filter is unchanged. -/
theorem preimage_Ici_of_le_lower {y : CoverContraction h} (hy : y.vertex ≤ a) :
    project h ⁻¹' Ici y = Ici y.vertex := by
  rw [preimage_Ici_of_le h (hy.trans h.le), union_eq_left.mpr (Ici_subset_Ici.mpr hy)]

assert_standard_axioms project_le_iff
assert_standard_axioms preimage_Iic_project_upper
assert_standard_axioms preimage_Iic_of_le
assert_standard_axioms le_project_iff
assert_standard_axioms preimage_Ici_of_le

end CoverContraction

end TopologyByExample.FinitePoset
