/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Lift
public import TopologyByExample.Theorems.Banach.ProjectionFactors
public import TopologyByExample.Cardinals.Operators

/-!
# Products of Banach spaces

An infinite-dimensional space absorbs precisely the Banach factors
whose density is at most its own. In this case the homeomorphism can
approximate the first projection with variable precision.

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

omit [CompleteSpace X] [CompleteSpace Y] [NormedSpace ℝ X] [NormedSpace ℝ Y] in
/-- The density of a product, allowing different universes. -/
theorem density_prod :
    density (X × Y) = max (lift.{v} (density X)) (lift.{u} (density Y)) := by
  let e : ULift.{v} X × ULift.{u} Y ≃ₜ X × Y :=
    Homeomorph.ulift.prodCongr Homeomorph.ulift
  rw [← density_homeomorph e, ← weight_eq_density, weight_prod,
    weight_eq_density, weight_eq_density, density_ulift, density_ulift]

/-- Exact criterion for absorption of a Banach factor. -/
theorem banach_homeomorph_prod_iff (hi : ¬ FiniteDimensional ℝ X) :
    Nonempty ((X × Y) ≃ₜ X) ↔ lift.{u} (density Y) ≤ lift.{v} (density X) := by
  rw [homeomorph_iff_lift_density_eq (infinite_prod_left hi Y) hi, lift_id'.{u, v},
    lift_umax.{u, v}, density_prod, max_eq_left_iff]

/-- The projection forgetting a factor of no greater density is a
near-homeomorphism. -/
theorem near_fst_of_lift_density_le (hi : ¬ FiniteDimensional ℝ X)
    (h : lift.{u} (density Y) ≤ lift.{v} (density X)) :
    IsNearHomeomorphism (@Prod.fst X Y) :=
  (near_fst_self hi).fst_of_absorbs ((banach_homeomorph_prod_iff hi).mpr h).some

/-- Same-universe form of the product theorem. -/
theorem banach_homeomorph_prod {E F : Type u} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [CompleteSpace E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [CompleteSpace F] (hi : ¬ FiniteDimensional ℝ E) (h : density F ≤ density E) :
    Nonempty ((E × F) ≃ₜ E) :=
  (banach_homeomorph_prod_iff hi).mpr (by simpa only [lift_id] using h)

/-- There is no separability requirement for the square. -/
theorem banach_homeomorph_square (hi : ¬ FiniteDimensional ℝ X) :
    Nonempty ((X × X) ≃ₜ X) := banach_homeomorph_prod hi le_rfl

end TopologyByExample.Banach
