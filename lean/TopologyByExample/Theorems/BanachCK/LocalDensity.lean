/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.OnePoint
public import TopologyByExample.Theorems.BanachCK.Values
public import TopologyByExample.Cardinals.ContinuousMapDensity
public import TopologyByExample.Theorems.Banach.Products

/-!
# Density of functions vanishing at infinity

Evaluation at a point is onto. Splitting off the value at infinity
therefore leaves density unchanged, even for a nonseparable range.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter TopologicalSpace

namespace TopologyByExample.BanachCK.C0

open Cardinals Banach Cardinal Module

universe u v w z

open scoped ZeroAtInfty

variable {X : Type u} [TopologicalSpace X] [T2Space X] [WeaklyLocallyCompactSpace X]
  {E : Type v} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Evaluation at one point gives the lower bound from the range. -/
theorem density_le_density_zeroAtInfty [Nonempty X] :
    lift.{u} (density E) ≤ density C₀(X, E) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  have h := lift_density_le_of_denseRange (evalCLM (E := E) x).continuous
    (surjective_evalCLM x).denseRange
  rw [lift_umax.{v, u}, lift_id'.{v, u}] at h
  exact h

/-- Splitting off the values at infinity preserves density. -/
theorem density_onePoint_eq [Nonempty X] :
    density C(OnePoint X, E) = density C₀(X, E) := by
  rw [density_homeomorph (onePointEquiv (𝕜 := ℝ)).toHomeomorph, density_prod,
    lift_umax.{v, u}, lift_id'.{v, u}, max_eq_left density_le_density_zeroAtInfty]

/-- The density of the vector-valued space in terms of domain and range. -/
theorem density_zeroAtInfty [Nonempty X] [Nontrivial E] :
    density C₀(X, E) = max (lift.{v} (weight (OnePoint X))) (lift.{u} (density E)) := by
  rw [← density_onePoint_eq, density_continuousMap]

/-- For scalar functions the formula includes the empty domain. -/
theorem density_zeroAtInfty_real :
    density C₀(X, ℝ) = weight (OnePoint X) := by
  cases isEmpty_or_nonempty X with
  | inr h => rw [← density_onePoint_eq, density_continuousMap_real]
  | inl h =>
    have : Subsingleton C₀(X, ℝ) := ⟨fun f g ↦
      ZeroAtInftyContinuousMap.ext fun x ↦ isEmptyElim x⟩
    rw [density_eq_aleph0_iff.mpr inferInstance, weight_eq_aleph0_iff.mpr inferInstance]

end TopologyByExample.BanachCK.C0
