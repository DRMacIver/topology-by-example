/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.StoneCech
public import TopologyByExample.Theorems.BanachCK.GeneralClassification
public import TopologyByExample.Theorems.Banach.Power.Arbitrary

/-!
# Bounded functions and arbitrary powers of function spaces

Stone–Čech extension transfers the compact classification to the real
bounded continuous functions. On taking infinite Cartesian powers of
nonzero function spaces, only the number of factors and the weight of
the domain remain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.BanachCK

open Cardinals Banach Cardinal Module

universe u v w z

open scoped BoundedContinuousFunction

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Density of bounded real continuous functions, with the supremum norm. -/
theorem density_bounded_real : density (X →ᵇ ℝ) = weight (StoneCech X) := by
  let e : C(StoneCech X, ℝ) ≃ₗᵢ[ℝ] (X →ᵇ ℝ) := stoneCechEquiv
  rw [← density_homeomorph e.toHomeomorph, density_continuousMap_real]

/-- Complete classification without separation assumptions on the domains. -/
theorem bounded_real_homeomorph_iff :
    Nonempty ((X →ᵇ ℝ) ≃ₜ (Y →ᵇ ℝ)) ↔
      (Finite (StoneCech X) ∧ Finite (StoneCech Y) ∧
        Nonempty (StoneCech X ≃ StoneCech Y)) ∨
      (Infinite (StoneCech X) ∧ Infinite (StoneCech Y) ∧
        lift.{v} (weight (StoneCech X)) = lift.{u} (weight (StoneCech Y))) := by
  let e : C(StoneCech X, ℝ) ≃ₗᵢ[ℝ] (X →ᵇ ℝ) := stoneCechEquiv
  let f : C(StoneCech Y, ℝ) ≃ₗᵢ[ℝ] (Y →ᵇ ℝ) := stoneCechEquiv
  rw [← continuousMap_real_homeomorph_iff]
  exact ⟨fun ⟨g⟩ ↦ ⟨(e.toHomeomorph.trans g).trans f.toHomeomorph.symm⟩,
    fun ⟨g⟩ ↦ ⟨(e.toHomeomorph.symm.trans g).trans f.toHomeomorph⟩⟩

/-- For infinite Tychonoff domains one only needs the two weights. -/
theorem bounded_real_homeomorph_iff_weight_eq [T35Space X] [T35Space Y] [Infinite X] [Infinite Y] :
    Nonempty ((X →ᵇ ℝ) ≃ₜ (Y →ᵇ ℝ)) ↔
      lift.{v} (weight (StoneCech X)) = lift.{u} (weight (StoneCech Y)) := by
  have hx : Infinite (StoneCech X) := Infinite.of_injective _ injective_stoneCechUnit_of_t35Space
  have hy : Infinite (StoneCech Y) := Infinite.of_injective _ injective_stoneCechUnit_of_t35Space
  rw [bounded_real_homeomorph_iff, and_iff_right hy, and_iff_right hx,
    or_iff_right (fun h ↦ not_finite_iff_infinite.mpr hx h.1)]

variable {I : Type w} {J : Type z} [Infinite I] [Infinite J] [Nonempty X] [Nonempty Y]

/-- Classification of infinite powers of bounded functions. -/
theorem bounded_real_infinite_powers_iff :
    Nonempty ((I → (X →ᵇ ℝ)) ≃ₜ (J → (Y →ᵇ ℝ))) ↔
      Nonempty (I ≃ J) ∧ lift.{v} (weight (StoneCech X)) = lift.{u} (weight (StoneCech Y)) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨y⟩ := ‹Nonempty Y›
  have : Nontrivial (X →ᵇ ℝ) :=
    ⟨0, BoundedContinuousFunction.const X 1, fun he ↦ zero_ne_one (congrArg (· x) he)⟩
  have : Nontrivial (Y →ᵇ ℝ) :=
    ⟨0, BoundedContinuousFunction.const Y 1, fun he ↦ zero_ne_one (congrArg (· y) he)⟩
  rw [banach_infinite_powers_iff, density_bounded_real, density_bounded_real]

/-- Classification of infinite powers of continuous functions on compacta. -/
theorem continuousMap_real_infinite_powers_iff [CompactSpace X] [T2Space X]
    [CompactSpace Y] [T2Space Y] :
    Nonempty ((I → C(X, ℝ)) ≃ₜ (J → C(Y, ℝ))) ↔
      Nonempty (I ≃ J) ∧ lift.{v} (weight X) = lift.{u} (weight Y) := by
  rw [banach_infinite_powers_iff, density_continuousMap_real, density_continuousMap_real]

end TopologyByExample.BanachCK
