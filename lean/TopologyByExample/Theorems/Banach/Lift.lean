/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Classification
public import TopologyByExample.Cardinals.MetricDensity

/-!
# Comparison of Banach spaces in different universes

Density characters in two possibly distinct universes are compared in
a common universe. In particular a model built on a cardinal's chosen
representative can be used for a space in any compatible universe.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace Topology Set Metric
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open Cardinals

open Cardinal

universe u v

variable {X : Type u} {Y : Type v} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y] [CompleteSpace Y]

omit [CompleteSpace X] [NormedSpace ℝ X] in
theorem density_ulift : density (ULift.{v} X) = lift.{v} (density X) := by
  have h := lift_density_homeomorph (Homeomorph.ulift.{v} (X := X))
  rwa [lift_id'.{u, v}, lift_umax.{u, v}] at h

omit [CompleteSpace X] in
theorem infiniteDimensional_ulift (hi : ¬ FiniteDimensional ℝ X) :
    ¬ FiniteDimensional ℝ (ULift.{v} X) := by
  intro h
  exact hi (finiteDimensional_of_continuous_injective
    (Homeomorph.ulift.{v} (X := X)).symm.continuous
    (Homeomorph.ulift.{v} (X := X)).symm.injective).1

/-- Homeomorphism classification with no restriction on the universes. -/
theorem homeomorph_iff_lift_density_eq (hx : ¬ FiniteDimensional ℝ X)
    (hy : ¬ FiniteDimensional ℝ Y) :
    Nonempty (X ≃ₜ Y) ↔ lift.{v} (density X) = lift.{u} (density Y) := by
  refine ⟨fun ⟨e⟩ ↦ lift_density_homeomorph e, fun h ↦ ?_⟩
  have he : density (ULift.{v} X) = density (ULift.{u} Y) := by
    rwa [density_ulift, density_ulift]
  obtain ⟨e⟩ := homeomorph_of_density_eq (infiniteDimensional_ulift hx)
    (infiniteDimensional_ulift hy) he
  exact ⟨Homeomorph.ulift.symm.trans (e.trans Homeomorph.ulift)⟩

/-- Complete criterion, including the zero and finite-dimensional cases. -/
theorem banach_homeomorph_iff_lift :
    Nonempty (X ≃ₜ Y) ↔
      (FiniteDimensional ℝ X ∧ FiniteDimensional ℝ Y ∧
        Module.finrank ℝ X = Module.finrank ℝ Y) ∨
      (¬ FiniteDimensional ℝ X ∧ ¬ FiniteDimensional ℝ Y ∧
        lift.{v} (density X) = lift.{u} (density Y)) := by
  constructor
  · rintro ⟨e⟩
    exact (dimensions_of_homeomorph e).imp_right fun ⟨hx, hy⟩ ↦
      ⟨hx, hy, lift_density_homeomorph e⟩
  rintro (⟨hx, hy, he⟩ | ⟨hx, hy, he⟩)
  · exact nonempty_homeomorph_iff_of_finiteDimensional.mpr ⟨hx, he⟩
  exact (homeomorph_iff_lift_density_eq hx hy).mpr he

end TopologyByExample.Banach
