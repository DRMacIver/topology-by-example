/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinGroup
public import Mathlib.Topology.Algebra.PontryaginDual

/-!
# Coordinate characters and compact-open tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open scoped symmDiff
open RankedP

/-- Circle-valued characters carry the compact-open topology. -/
abbrev Dual (I J : Type) := ContinuousMonoidHom (Power I J) Circle

/-- The character group of the character group. -/
abbrev Bidual (I J : Type) := ContinuousMonoidHom (Dual I J) Circle

variable {I J G : Type} [CommGroup G] [TopologicalSpace G]

theorem sign_value (z : Circle) (h : z * z = 1) : z = 1 ∨ z = -1 := by
  have hz : (z : ℂ) ^ 2 = 1 := by rw [sq, ← Circle.coe_mul, h, Circle.coe_one]
  simpa only [← Circle.coe_one, ← Circle.coe_neg, Circle.coe_inj] using sq_eq_one_iff.mp hz

theorem power_square (x : Power I J) : x * x = 1 :=
  funext fun j ↦ Row.ext (symmDiff_self (x j).val)

theorem dual_square (χ : Dual I J) : χ * χ = 1 := by
  apply ContinuousMonoidHom.ext
  intro x
  change χ x * χ x = 1
  rw [← map_mul, power_square, map_one]

theorem value (χ : Dual I J) (x : Power I J) : χ x = 1 ∨ χ x = -1 :=
  sign_value _ (by rw [← map_mul, power_square, map_one])

/-- Compact-open neighbourhoods of a Boolean character include tests
of exact agreement on any one compact set. -/
theorem agreement (h : ∀ x : G, x * x = 1) {K : Set G}
    (hk : IsCompact K) (χ : ContinuousMonoidHom G Circle) :
    {ψ : ContinuousMonoidHom G Circle | ∀ x ∈ K, ψ x = χ x} ∈ 𝓝 χ := by
  let V := {ψ : ContinuousMonoidHom G Circle | MapsTo ψ K ({-1} : Set Circle)ᶜ}
  have ho : IsOpen V :=
    isOpen_induced (ContinuousMap.isOpen_setOfPred_mapsTo hk isClosed_singleton.isOpen_compl)
  have ht : χ / χ ∈ V := by
    rw [div_self']
    exact fun _ _ ↦ (Circle.neg_ne_self 1).symm
  have hu := (continuous_id.div' (continuous_const (y := χ))).continuousAt.preimage_mem_nhds
    (ho.mem_nhds ht)
  refine mem_of_superset hu fun ψ hψ x hx ↦ ?_
  apply div_eq_one.mp
  have he : (ψ / χ) x = 1 ∨ (ψ / χ) x = -1 :=
    sign_value _ (by rw [← map_mul, h, map_one])
  exact he.resolve_right (hψ hx)

/-- Evaluation at a specified array is continuous on the dual. -/
def evaluation (x : Power I J) : Bidual I J where
  toFun χ := χ x
  map_one' := rfl
  map_mul' _ _ := rfl
  continuous_toFun := continuous_eval_const _

end TopologyByExample.Leptin
