/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Character
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# Lifting one coordinate through an epimorphism onto a torus

Choose a lift of an irrational angle in the given circle factor. The closure of its powers
is compact abelian, and projects trivially to all other factors. Its character in the chosen
factor has infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Real
open scoped IsMulCommutative

namespace TopologyByExample.TorusRigidity

private theorem exists_infinite_order : ∃ z : Circle, Injective fun k : ℤ ↦ z ^ k := by
  refine ⟨Circle.exp (√2 * (2 * π)), ?_⟩
  intro m n h
  by_contra hne
  have he : Circle.exp (((m - n : ℤ) : ℝ) * (√2 * (2 * π))) = 1 := by
    rw [Circle.exp_intCast_mul, zpow_sub, ← div_eq_mul_inv, div_eq_one]
    exact h
  obtain ⟨k, hk⟩ := Circle.exp_eq_one.mp he
  apply (irrational_sqrt_two.intCast_mul (sub_ne_zero.mpr hne)).ne_int k
  rw [← mul_assoc] at hk
  exact mul_right_cancel₀ (show (2 : ℝ) * π ≠ 0 by positivity) hk

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [T2Space G] {ι : Type*}

private def proj (χ : G →ₜ* (ι → Circle)) (i : ι) : G →ₜ* Circle where
  toFun g := χ g i
  map_one' := congrFun (map_one χ) i
  map_mul' a b := congrFun (map_mul χ a b) i
  continuous_toFun := (continuous_apply i).comp χ.continuous

/-- Lift an exponential in one coordinate while leaving the other coordinates fixed. -/
theorem exists_coordinate_curve {χ : G →ₜ* (ι → Circle)} (hχ : Surjective χ) (i : ι) :
    ∃ s : C(ℝ, G), s 0 = 1 ∧ (∀ t, χ (s t) i = Circle.exp t) ∧
      ∀ t j, j ≠ i → χ (s t) j = 1 := by
  classical
  obtain ⟨z, hz⟩ := exists_infinite_order
  obtain ⟨g, hg⟩ := hχ fun j ↦ if j = i then z else 1
  let A := (Subgroup.zpowers g).topologicalClosure
  let : CompactSpace A :=
    isCompact_iff_compactSpace.mp (Subgroup.zpowers g).isClosed_topologicalClosure.isCompact
  let u : A := ⟨g, (Subgroup.zpowers g).le_topologicalClosure (Subgroup.mem_zpowers g)⟩
  let α : A →ₜ* Circle := ⟨(proj χ i).toMonoidHom.comp A.subtype,
    (proj χ i).continuous.comp continuous_subtypeVal⟩
  have hu : α u = z := by
    change χ g i = z
    simp [hg]
  have hα : Injective fun k : ℤ ↦ α ^ k := by
    intro m n h
    let e : (A →ₜ* Circle) →* Circle := ⟨⟨fun β ↦ β u, rfl⟩, fun _ _ ↦ rfl⟩
    apply hz
    have hh := congrArg e h
    rw [map_zpow, map_zpow] at hh
    rw [← hu]
    exact hh
  obtain ⟨s, hs, he⟩ := exists_character_curve hα
  refine ⟨⟨fun t ↦ s t, continuous_subtypeVal.comp s.continuous⟩, ?_, he, ?_⟩
  · change (s 0 : G) = 1
    simp [hs]
  · intro t j hj
    let K := (proj χ j).toMonoidHom.ker
    have hK : A ≤ K := by
      apply Subgroup.topologicalClosure_minimal
      · apply Subgroup.zpowers_le.mpr
        change χ g j = 1
        simp [hg, hj]
      · exact isClosed_singleton.preimage (proj χ j).continuous
    exact hK (s t).property

end TopologyByExample.TorusRigidity
