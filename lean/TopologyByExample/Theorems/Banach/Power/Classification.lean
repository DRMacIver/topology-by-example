/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Power.Dimension
public import TopologyByExample.Theorems.Banach.DimensionClassification

/-!
# Classification of all real Banach powers

The finite part of the classification uses invariance of dimension.
The infinite part uses the density of one factor and the cardinality
of the index, both floored at ℵ₀.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal TopologicalSpace

namespace TopologyByExample.Banach

open Cardinals

universe u v w z

variable {I : Type u} {J : Type v} {E : Type w} {F : Type z}
  [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F]

/-- Two arbitrary Cartesian powers of real Banach spaces are homeomorphic
exactly when they have the same finite dimension or are both
infinite-dimensional with matching index invariant and factor density.
This includes the empty product and the zero space. -/
theorem banach_powers_iff :
    Nonempty ((I → E) ≃ₜ (J → F)) ↔
      (FiniteDimensional ℝ (I → E) ∧ FiniteDimensional ℝ (J → F) ∧
        Nat.card I * Module.finrank ℝ E = Nat.card J * Module.finrank ℝ F) ∨
      (¬ FiniteDimensional ℝ (I → E) ∧ ¬ FiniteDimensional ℝ (J → F) ∧
        lift.{v} (card I) = lift.{u} (card J) ∧
        lift.{z} (density E) = lift.{w} (density F)) := by
  rw [← finrank_power, ← finrank_power]
  constructor
  · rintro ⟨e⟩
    rcases dimensions_of_homeomorph e with h | ⟨hi, hj⟩
    · exact .inl h
    obtain ⟨_, _, h⟩ := infiniteDimensional_power_iff.mp hi
    obtain ⟨_, _, g⟩ := infiniteDimensional_power_iff.mp hj
    exact .inr ⟨hi, hj, (banach_power_homeomorph_iff h g).mp ⟨e⟩⟩
  rintro (⟨hi, hj, hd⟩ | ⟨hi, hj, hd⟩)
  · exact nonempty_homeomorph_iff_of_finiteDimensional.mpr ⟨hi, hd⟩
  obtain ⟨_, _, h⟩ := infiniteDimensional_power_iff.mp hi
  obtain ⟨_, _, g⟩ := infiniteDimensional_power_iff.mp hj
  exact (banach_power_homeomorph_iff h g).mpr hd

/-- Two positive finite Cartesian powers are classified by their
dimensions in the finite-dimensional case and their factor densities in
the infinite-dimensional case. -/
theorem banach_finite_powers_iff [Nonempty I] [Nonempty J] [Finite I] [Finite J]
    [Nontrivial E] [Nontrivial F] :
    Nonempty ((I → E) ≃ₜ (J → F)) ↔
      (FiniteDimensional ℝ E ∧ FiniteDimensional ℝ F ∧
        Nat.card I * Module.finrank ℝ E = Nat.card J * Module.finrank ℝ F) ∨
      (¬ FiniteDimensional ℝ E ∧ ¬ FiniteDimensional ℝ F ∧
        lift.{z} (density E) = lift.{w} (density F)) := by
  simp only [banach_powers_iff, finiteDimensional_power_iff, ‹Finite I›, ‹Finite J›, true_and,
    card_eq_aleph0_iff.mpr (inferInstance : Countable I),
    card_eq_aleph0_iff.mpr (inferInstance : Countable J), lift_aleph0, eq_self]

end TopologyByExample.Banach
