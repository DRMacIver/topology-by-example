/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Basic
public import TopologyByExample.Theorems.CutPoints

/-!
# Lower bounds of three and four points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.SmallCardinalities

universe u v
variable {X : Type u} {Y : Type v}

private theorem invariant [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ) (e : X ≃ₜ Y) :
    (n : Cardinal) ≤ #X ↔ (n : Cardinal) ≤ #Y := by
  rw [← lift_le.{v}, ← lift_le.{u, v} (b := #Y), e.toEquiv.lift_cardinal_eq,
    lift_natCast, lift_natCast]

/-- Homeomorphisms preserve having at least three points. -/
theorem three_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    3 ≤ #X ↔ 3 ≤ #Y := by
  simpa using invariant 3 e

/-- Homeomorphisms preserve having at least four points. -/
theorem four_iff [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    4 ≤ #X ↔ 4 ≤ #Y := by
  simpa using invariant 4 e

/-- At least three points imply nontriviality. -/
theorem not_subsingleton (h : 3 ≤ #X) : ¬ Subsingleton X :=
  fun hs ↦ (by norm_num : ¬ (3 : Cardinal) ≤ 1) (h.trans (le_one_iff_subsingleton.mpr hs))

/-- Four points suffice for three. -/
theorem three_of_four (h : 4 ≤ #X) : 3 ≤ #X := le_trans (by norm_num) h

/-- An infinite set has at least four elements. -/
theorem four_of_not_finite (h : ¬ Finite X) : 4 ≤ #X :=
  ofNat_le_aleph0.trans (not_lt.mp (mt mk_lt_aleph0_iff.mp h))

/-- Removing a cut point leaves at least two points. -/
theorem three_of_hasCutPoint [TopologicalSpace X] [HasCutPoint X] : 3 ≤ #X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  have h : 1 < #({p}ᶜ : Set X) :=
    lt_of_not_ge fun h ↦ hp (mk_le_one_iff_set_subsingleton.mp h).isPreconnected
  have he : insert p ({p}ᶜ : Set X) = Set.univ := by simp [← Set.singleton_union]
  rw [← mk_univ, ← he, mk_insert (by simp)]
  exact (by norm_num : (3 : Cardinal) = 2 + 1).le.trans
    (add_le_add_left (two_le_iff_one_lt.mpr h) _)

/-- A nontrivial set gains a third point on adjoining a point. -/
theorem three_option [Nontrivial X] : 3 ≤ #(Option X) := by
  rw [mk_option]
  have h : 2 ≤ #X := two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr inferInstance)
  exact (by norm_num : (3 : Cardinal) = 2 + 1).le.trans (add_le_add_left h _)

/-- Adjoining one point takes two distinct points to three and three to four. -/
theorem extension :
    (Subsingleton X ∨ 3 ≤ #(Option X)) ∧ (4 ≤ #(Option X) → 3 ≤ #X) ∧
      (3 ≤ #X → 4 ≤ #(Option X)) := by
  refine ⟨?_, ?_, ?_⟩
  · rcases subsingleton_or_nontrivial X with h | h
    · exact .inl h
    · exact .inr three_option
  · rw [mk_option]
    intro h
    by_contra! hlt
    have hle : #X ≤ 2 := by
      rw [← Nat.cast_ofNat (R := Cardinal) (n := 2), ← lt_natCast_add_one_iff]
      norm_num
      exact hlt
    exact (by norm_num : ¬ (4 : Cardinal) ≤ 2 + 1) (h.trans (add_le_add_left hle _))
  · rw [mk_option]
    exact fun h ↦ (by norm_num : (4 : Cardinal) = 3 + 1).le.trans (add_le_add_left h _)

private theorem two_of_not_subsingleton (h : ¬ Subsingleton X) : 2 ≤ #X :=
  two_le_iff_one_lt.mpr (lt_of_not_ge (mt le_one_iff_subsingleton.mp h))

/-- A sum of two nontrivial sets has at least four points. -/
theorem four_sum {Z : Type v} : Subsingleton X ∨ Subsingleton Z ∨ 4 ≤ #(X ⊕ Z) := by
  by_cases hx : Subsingleton X
  · exact .inl hx
  by_cases hz : Subsingleton Z
  · exact .inr (.inl hz)
  rw [mk_sum]
  have hX : 2 ≤ lift.{v} #X := by rw [← lift_two.{v, u}, lift_le]; exact two_of_not_subsingleton hx
  have hZ : 2 ≤ lift.{u} #Z := by rw [← lift_two.{u, v}, lift_le]; exact two_of_not_subsingleton hz
  exact .inr (.inr ((by norm_num : (4 : Cardinal) = 2 + 2).le.trans
    (add_le_add hX hZ)))

/-- A product of two nontrivial sets has at least four points. -/
theorem four_prod {Z : Type v} : Subsingleton X ∨ Subsingleton Z ∨ 4 ≤ #(X × Z) := by
  by_cases hx : Subsingleton X
  · exact .inl hx
  by_cases hz : Subsingleton Z
  · exact .inr (.inl hz)
  rw [mk_prod]
  have hX : 2 ≤ lift.{v} #X := by rw [← lift_two.{v, u}, lift_le]; exact two_of_not_subsingleton hx
  have hZ : 2 ≤ lift.{u} #Z := by rw [← lift_two.{u, v}, lift_le]; exact two_of_not_subsingleton hz
  exact .inr (.inr ((by norm_num : (4 : Cardinal) = 2 * 2).le.trans
    (mul_le_mul' hX hZ)))

/-- A two-point set has fewer than three elements. -/
theorem not_three (h : #X = 2) : ¬ 3 ≤ #X := by rw [h]; norm_num

/-- A three-point set has fewer than four elements. -/
theorem not_four (h : #X = 3) : ¬ 4 ≤ #X := by rw [h]; norm_num

/-- A four-element finite type has at least four elements. -/
theorem four_of_card [Fintype X] (h : Fintype.card X = 4) : 4 ≤ #X := by
  rw [mk_fintype, h]
  norm_num

/-- The three-point set has size three. -/
theorem fin_three : #(Fin 3) = 3 := by
  rw [mk_fin]
  norm_num

/-- A change of topology leaves the two points of the Boolean type intact. -/
theorem pair : #(WithTopology Bool ⊤) = 2 :=
  (mk_congr (WithTopology.equiv Bool ⊤)).trans mk_bool

/-- A change of topology leaves the three elements intact. -/
theorem triple : #(WithTopology (Fin 3) ⊤) = 3 := by
  rw [mk_congr (WithTopology.equiv (Fin 3) ⊤), mk_fin]
  norm_num

/-- Adjoining a point to a two-element set gives three elements. -/
theorem option_three (h : #X = 2) : #(Option X) = 3 := by
  rw [mk_option, h]
  norm_num

/-- Taking the sum of a singleton and a two-element set gives three elements. -/
theorem sum_three {Z : Type} (h : #Z = 2) : #(Unit ⊕ Z) = 3 := by
  rw [mk_sum, lift_id, lift_id, h]
  norm_num

end TopologyByExample.SmallCardinalities
