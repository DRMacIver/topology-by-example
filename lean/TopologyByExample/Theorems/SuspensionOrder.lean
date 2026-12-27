/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationCW

/-!
# Adding two maximal elements to a finite order

Join each vertex of an order to each of two new incomparable maxima.
The cylinder on the original realization maps to the realization of the
enlarged order. At a parameter t the two maximal weights are the positive
parts of 1 − 2t and 2t − 1. The remaining mass is distributed on the
original vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval

namespace TopologyByExample.McCord

/-- The suspension order with two incomparable new maxima. -/
inductive Suspend (P : Type*)
  | base (p : P)
  | pole (b : Bool)

namespace Suspend

variable {P : Type*}

/-- Identify the vertex set with the disjoint union of the old and new vertices. -/
def vertices : P ⊕ Bool ≃ Suspend P where
  toFun := Sum.elim base pole
  invFun
    | base p => Sum.inl p
    | pole b => Sum.inr b
  left_inv x := by cases x <;> rfl
  right_inv x := by cases x <;> rfl

instance [Fintype P] : Fintype (Suspend P) := Fintype.ofEquiv _ vertices

variable [PartialOrder P]

/-- Every old element lies below both poles. -/
def rel : Suspend P → Suspend P → Prop
  | base p, base q => p ≤ q
  | base _, pole _ => True
  | pole _, base _ => False
  | pole a, pole b => a = b

instance : PartialOrder (Suspend P) where
  le := rel
  le_refl p := by cases p <;> simp [rel]
  le_trans p q r := by
    cases p <;> cases q <;> cases r <;>
      simp only [rel, false_implies, implies_true] <;> first | exact le_trans | exact Eq.trans
  le_antisymm p q := by
    cases p <;> cases q <;>
      simp only [rel, base.injEq, pole.injEq, false_implies, implies_true] <;>
      first | exact le_antisymm | exact fun h _ ↦ h

/-- Weight at the lower end of the suspension. -/
def south (t : I) : ℝ := max (1 - 2 * t.val) 0

/-- Weight at the upper end of the suspension. -/
def north (t : I) : ℝ := max (2 * t.val - 1) 0

/-- Total mass remaining on the equator. -/
def equator (t : I) : ℝ := 1 - south t - north t

theorem equator_nonneg (t : I) : 0 ≤ equator t := by
  unfold equator north south
  rcases le_total (2 * t.val) 1 with h | h
  · rw [max_eq_left (sub_nonneg.mpr h), max_eq_right (sub_nonpos.mpr h)]
    linarith [t.property.1]
  · rw [max_eq_right (sub_nonpos.mpr h), max_eq_left (sub_nonneg.mpr h)]
    linarith [t.property.2]

theorem equator_zero (t : I) : equator t = 0 ↔ t = 0 ∨ t = 1 := by
  constructor
  · intro ht
    unfold equator north south at ht
    rcases le_total (2 * t.val) 1 with h | h
    · rw [max_eq_left (sub_nonneg.mpr h), max_eq_right (sub_nonpos.mpr h)] at ht
      exact Or.inl (Subtype.ext (show t.val = 0 by linarith))
    · rw [max_eq_right (sub_nonpos.mpr h), max_eq_left (sub_nonneg.mpr h)] at ht
      exact Or.inr (Subtype.ext (show t.val = 1 by linarith))
  · rintro (rfl | rfl) <;> norm_num [equator, north, south]

theorem latitude (t : I) : 1 - south t + north t = 2 * t.val := by
  unfold south north
  rcases le_total (2 * t.val) 1 with h | h
  · rw [max_eq_left (sub_nonneg.mpr h), max_eq_right (sub_nonpos.mpr h)]
    ring
  · rw [max_eq_right (sub_nonpos.mpr h), max_eq_left (sub_nonneg.mpr h)]
    ring

variable [Fintype P]

omit [PartialOrder P] in
theorem sum_vertices (u : Suspend P → ℝ) :
    ∑ v, u v = ∑ p, u (base p) + (u (pole true) + u (pole false)) := by
  rw [← Equiv.sum_comp vertices u, Fintype.sum_sum_type]
  simp [vertices]

/-- Coordinates of a point in one of the two cones. -/
def mass (x : Realization P) (t : I) : Suspend P → ℝ
  | base p => equator t * x.weight p
  | pole false => south t
  | pole true => north t

theorem mass_nonneg (x : Realization P) (t : I) (v : Suspend P) : 0 ≤ mass x t v := by
  rcases v with p | (_ | _)
  · exact mul_nonneg (equator_nonneg _) (x.weight_nonneg _)
  · exact le_max_right _ _
  · exact le_max_right _ _

theorem sum_mass (x : Realization P) (t : I) : ∑ v, mass x t v = 1 := by
  rw [sum_vertices]
  simp only [mass, ← Finset.mul_sum, Realization.sum_weight, mul_one, equator]
  ring

theorem mass_comparable (x : Realization P) (t : I) (v w : Suspend P)
    (hv : 0 < mass x t v) (hw : 0 < mass x t w) : v ≤ w ∨ w ≤ v := by
  have h (i) (hi : 0 < mass x t (base i)) : 0 < x.weight i :=
    pos_of_mul_pos_right hi (equator_nonneg _)
  rcases v with i | a <;> rcases w with j | b
  · exact x.weight_comparable (h i hv) (h j hw)
  · exact Or.inl trivial
  · exact Or.inr trivial
  · cases a <;> cases b
    · exact Or.inl le_rfl
    · simp [mass, south, north] at hv hw
      linarith
    · simp [mass, south, north] at hv hw
      linarith
    · exact Or.inl le_rfl

/-- The cylinder projected to the realization of the suspension order. -/
def cylinder : C(Realization P × I, Realization (Suspend P)) where
  toFun z := ⟨mass z.1 z.2, mass_nonneg _ _, sum_mass _ _, fun _ _ ↦ mass_comparable _ _ _ _⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    rcases i with p | (_ | _) <;> simp only [mass, equator, north, south] <;> fun_prop

/-- The only identifications in the cylinder are the two end collapses. -/
theorem cylinder_eq (x y : Realization P) (t u : I) :
    cylinder (x, t) = cylinder (y, u) ↔ t = u ∧ (t = 0 ∨ t = 1 ∨ x = y) := by
  constructor
  · intro he
    have h (v) : mass x t v = mass y u v := congrArg (fun z ↦ z.weight v) he
    have ht : t = u := by
      have hs : south t = south u := h (pole false)
      have hn : north t = north u := h (pole true)
      exact Subtype.ext (by linarith [latitude t, latitude u])
    subst u
    refine ⟨rfl, ?_⟩
    by_cases heq : equator t = 0
    · exact ((equator_zero _).mp heq).imp id Or.inl
    · exact Or.inr (Or.inr (Subtype.ext (funext fun i ↦ mul_left_cancel₀ heq (h (base i)))))
  · rintro ⟨rfl, he⟩
    rcases or_assoc.symm.mp he with h | rfl
    · apply Subtype.ext
      funext v
      change mass x t v = mass y t v
      rcases v with p | (_ | _) <;> simp [mass, (equator_zero _).mpr h]
    · rfl

end Suspend

end TopologyByExample.McCord
