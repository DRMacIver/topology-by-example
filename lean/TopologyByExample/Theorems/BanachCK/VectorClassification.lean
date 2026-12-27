/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.FiniteClassification
public import TopologyByExample.Cardinals.ContinuousMapDensity
public import TopologyByExample.Theorems.Banach.Power.Dimension
public import TopologyByExample.Theorems.Banach.Lift

/-!
# The complete topological invariants of vector-valued continuous functions

For a nonempty compact Hausdorff domain and nonzero real Banach range,
finite dimension is equivalent to finiteness of the domain and finite
dimension of the range. In all other cases the maximum of the weight
and the density character determines the homeomorphism type.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.BanachCK

open Cardinals Banach Cardinal Module

universe u v w z

variable {K : Type u} {L : Type v} [TopologicalSpace K] [CompactSpace K] [T2Space K]
  [TopologicalSpace L] [CompactSpace L] [T2Space L]
variable {E : Type w} {F : Type z} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

omit [CompactSpace K] in
/-- For finite domains the dimension is given by the product rule.
This also holds for infinite-dimensional ranges with the zero convention for finrank. -/
theorem finrank_continuousMap [Finite K] :
    finrank ℝ C(K, E) = Nat.card K * finrank ℝ E := by
  rw [(equivFnOfDiscrete K E).finrank_eq, finrank_power]

variable [Nonempty K] [Nontrivial E]

/-- When neither factor degenerates, finite dimension requires a finite
domain and finite-dimensional values. -/
theorem finiteDimensional_continuousMap_iff :
    FiniteDimensional ℝ C(K, E) ↔ Finite K ∧ FiniteDimensional ℝ E := by
  cases finite_or_infinite K with
  | inr h =>
    exact iff_of_false infiniteDimensional_continuousMap (fun e ↦ not_finite_iff_infinite.mpr h e.1)
  | inl h =>
    let e := equivFnOfDiscrete K E
    rw [← finiteDimensional_power_iff]
    exact ⟨fun _ ↦ FiniteDimensional.of_injective e.symm.toLinearMap e.symm.injective,
      fun _ ↦ FiniteDimensional.of_injective e.toLinearMap e.injective⟩

variable [Nonempty L] [Nontrivial F] [CompleteSpace E] [CompleteSpace F]

/-- Classification of vector-valued continuous functions across universes. -/
theorem continuousMap_homeomorph_iff :
    Nonempty (C(K, E) ≃ₜ C(L, F)) ↔
      ((Finite K ∧ FiniteDimensional ℝ E) ∧ (Finite L ∧ FiniteDimensional ℝ F) ∧
        Nat.card K * finrank ℝ E = Nat.card L * finrank ℝ F) ∨
      (¬ (Finite K ∧ FiniteDimensional ℝ E) ∧ ¬ (Finite L ∧ FiniteDimensional ℝ F) ∧
        lift.{max v z} (max (lift.{w} (weight K)) (lift.{u} (density E))) =
        lift.{max u w} (max (lift.{z} (weight L)) (lift.{v} (density F)))) := by
  rw [banach_homeomorph_iff_lift, finiteDimensional_continuousMap_iff,
    finiteDimensional_continuousMap_iff, density_continuousMap, density_continuousMap]
  apply or_congr_left
  apply and_congr_right
  rintro ⟨hk, _⟩
  apply and_congr_right
  rintro ⟨hl, _⟩
  rw [finrank_continuousMap, finrank_continuousMap]

end TopologyByExample.BanachCK
