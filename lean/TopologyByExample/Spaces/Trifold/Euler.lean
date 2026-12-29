/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Trifold.FibreEuler
public import TopologyByExample.Spaces.Trifold.Complex
public import TopologyByExample.Spaces.ReflectedPower.Homology
public import TopologyByExample.Theorems.AsphericalMaps.Lefschetz
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Negative Euler characteristic of the triple quotient

The identity lifts on the total and horizontal resolutions.
Convolving the counts of the orbits gives the product of the
positive Euler characteristic of the base with the negative
Euler characteristic of the fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Trifold

open OrbitLefschetz Signature TriangleGroups.Dual Dual.Extension Dual.Product
open CWComplexes Module
open Reflected (Base base_cover)

attribute [local instance] contractible PairedPlanes.contractible compact cw Signature.infinite

theorem euler_product :
    Lefschetz.number (ContinuousMap.id Space) =
      Lefschetz.number (ContinuousMap.id Base) *
        ((Nat.card (labels₀ K).I : ℚ) - Nat.card (labels₁ K).I + Nat.card (labels₂ K).I) := by
  obtain ⟨ha, hb⟩ := Reflected.base_finite
  rw [chi covering model finite_model 6 empty_model,
    chi base_cover row finite_row 4 diagram.empty_cells]
  let a (n : ℕ) : ℚ := Nat.card (Row row n)
  have h₀ : IsEmpty (Row row 0) := ⟨fun x ↦ Empty.elim x.out⟩
  have h₁ : IsEmpty (Row row 1) := ⟨fun x ↦ Empty.elim x.out⟩
  have h₇ : IsEmpty (Row row 7) := ⟨fun x ↦ Empty.elim x.out⟩
  have h₈ : IsEmpty (Row row 8) := ⟨fun x ↦ Empty.elim x.out⟩
  refine Eq.trans ?_ (convolution a _ _ _ (by simp [a]) (by simp [a])
    (by simp [a]) (by simp [a]))
  apply Finset.sum_congr rfl
  intro n _
  have h : Nat.card (model.C n) =
      Nat.card (Row row (n + 2)) * Nat.card (labels₀ K).I +
      (Nat.card (Row row (n + 1)) * Nat.card (labels₁ K).I +
      Nat.card (Row row n) * Nat.card (labels₂ K).I) :=
    count row fibreData finite_row no_corner n
  rw [h]
  push_cast
  rfl

theorem euler :
    273 * Lefschetz.number (ContinuousMap.id Space) =
      (2 + (finrank ℚ (SingularHomology ℚ Base 2) : ℚ)) * (Nat.card Letters.G * (-122 : ℚ)) := by
  rw [euler_product, Lefschetz.number_id_of_euler Reflected.base_euler,
    mul_left_comm, fibre_euler]
  push_cast
  rfl

theorem negative : Lefschetz.number (ContinuousMap.id Space) < 0 := by
  have hb : 0 < 2 + (finrank ℚ (SingularHomology ℚ Base 2) : ℚ) := by positivity
  have hg : 0 < (Nat.card Letters.G : ℚ) := by exact_mod_cast Nat.card_pos
  have h := mul_neg_of_pos_of_neg hb (mul_neg_of_pos_of_neg hg (show (-122 : ℚ) < 0 by decide))
  rw [← euler] at h
  linarith

theorem not_eulerZero : ¬EulerCharacteristicZeroSpace Space :=
  fun h ↦ negative.ne (Lefschetz.number_id_zero h)

theorem not_rational : ¬RationallyAcyclicSpace Space := by
  intro h
  have h₁ := Lefschetz.number_id_of_euler (X := Space) HasEulerOver.of_acyclic
  have h₀ := negative
  rw [h₁] at h₀
  norm_num at h₀

assert_standard_axioms euler
assert_standard_axioms not_eulerZero
assert_standard_axioms not_rational

end TopologyByExample.TriangleGroups.Trifold
