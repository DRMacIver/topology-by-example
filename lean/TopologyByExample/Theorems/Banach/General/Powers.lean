/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.General.Products
public import TopologyByExample.Theorems.Banach.Power.Classification

/-!
# Arbitrary Cartesian powers of Fréchet spaces

Transport the Banach power theorem along the homeomorphism with a
Banach model. A countably infinite power of a nonzero finite-dimensional
space has the same type as any separable infinite-dimensional space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals Frechet

universe u v w z

open Cardinal Module

theorem dimensional_invariants {E F : Type*} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [T2Space E]
    [AddCommGroup F] [Module ℝ F] [TopologicalSpace F] [IsTopologicalAddGroup F]
    [ContinuousSMul ℝ F] [T2Space F] (e : E ≃ₜ F) :
    (FiniteDimensional ℝ E ↔ FiniteDimensional ℝ F) ∧ finrank ℝ E = finrank ℝ F := by
  rcases dimensions_of_homeomorph e with ⟨h, g, he⟩ | ⟨h, g⟩
  · exact ⟨iff_of_true h g, he⟩
  exact ⟨iff_of_false h g, (finrank_of_not_finite h).trans (finrank_of_not_finite g).symm⟩

variable {I : Type u} {J : Type v}
variable {X : Type w} [AddCommGroup X] [Module ℝ X] [TopologicalSpace X]
  [IsTopologicalAddGroup X] [ContinuousSMul ℝ X] [LocallyConvexSpace ℝ X]
  [IsCompletelyMetrizableSpace X]
variable {Y : Type z} [AddCommGroup Y] [Module ℝ Y] [TopologicalSpace Y]
  [IsTopologicalAddGroup Y] [ContinuousSMul ℝ Y] [LocallyConvexSpace ℝ Y]
  [IsCompletelyMetrizableSpace Y]

/-- Classification of arbitrary Cartesian powers of Fréchet spaces,
including finite, infinite, empty and degenerate powers. -/
theorem frechet_powers_iff :
    Nonempty ((I → X) ≃ₜ (J → Y)) ↔
      (FiniteDimensional ℝ (I → X) ∧ FiniteDimensional ℝ (J → Y) ∧
        Nat.card I * finrank ℝ X = Nat.card J * finrank ℝ Y) ∨
      (¬ FiniteDimensional ℝ (I → X) ∧ ¬ FiniteDimensional ℝ (J → Y) ∧
        lift.{v} (card I) = lift.{u} (card J) ∧
        lift.{z} (density X) = lift.{w} (density Y)) := by
  obtain ⟨E, _, _, _, ⟨a⟩⟩ := frechet_banach_model X
  obtain ⟨F, _, _, _, ⟨b⟩⟩ := frechet_banach_model Y
  let c : (I → X) ≃ₜ (I → E) := Homeomorph.piCongrRight fun _ ↦ a
  let d : (J → Y) ≃ₜ (J → F) := Homeomorph.piCongrRight fun _ ↦ b
  rw [nonempty_homeomorph_congr c d, banach_powers_iff, (dimensional_invariants c).1,
    (dimensional_invariants d).1, (dimensional_invariants a).2, (dimensional_invariants b).2,
    density_homeomorph a, density_homeomorph b]

/-- Only the index cardinal and the density of the factor remain in
the infinite power case. -/
theorem frechet_infinite_powers_iff [Infinite I] [Infinite J] [Nontrivial X] [Nontrivial Y] :
    Nonempty ((I → X) ≃ₜ (J → Y)) ↔
      Nonempty (I ≃ J) ∧ lift.{z} (density X) = lift.{w} (density Y) := by
  have hi : ¬ FiniteDimensional ℝ (I → X) :=
    infiniteDimensional_power_iff.mpr ⟨inferInstance, inferInstance, .inl inferInstance⟩
  have hj : ¬ FiniteDimensional ℝ (J → Y) :=
    infiniteDimensional_power_iff.mpr ⟨inferInstance, inferInstance, .inl inferInstance⟩
  simp only [frechet_powers_iff, hi, hj, false_and, false_or, not_false_eq_true, true_and,
    card_eq_mk, lift_mk_eq']

/-- Every Cartesian power of an infinite-dimensional Fréchet space
has a basis whose members are carried to one another by ambient homeomorphisms. -/
theorem basicallyHomogeneous_frechet_power (hx : ¬ FiniteDimensional ℝ X) (K : Type*) :
    BasicallyHomogeneous (K → X) := by
  obtain ⟨E, _, _, _, hi, ⟨a⟩⟩ := infinite_banach_model hx
  exact (basicallyHomogeneous_banach_power hi K).of_homeomorph
    (Homeomorph.piCongrRight fun _ ↦ a.symm)

end TopologyByExample.Banach
