/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Bounding
public import TopologyByExample.Forcing.Cichon.Families.Power
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers

/-!
# The continuum via the internal powerset

For an internal cardinal K, equality on Baire reals has minimum K exactly
when K and the internal powerset of ω inject into each other in the model.
This specializes to the existing predicate for continuum equal to ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open ZFSet

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K D : ZFSet.{u}}

/-- If no smaller ordinal accommodates D, then K injects into D. -/
theorem inject_of_minimal (hK : K ∈ N) (hk : K.IsOrdinal) (hD : D ∈ N)
    (h : ∀ a ∈ K, ¬ HasInjectionIn N D a) : HasInjectionIn N K D := by
  obtain ⟨θ, hθ, ho, f, hf, hi, hs⟩ := exists_hasBijectionIn_ordinal hD
  rcases ho.mem_or_subset hk with hlt | hle
  · exact (h θ hlt (hasInjectionIn_of_hasSurjectionIn hD hθ ⟨f, hf, hs⟩)).elim
  exact hasInjectionIn_trans hK hθ hD (hasInjectionIn_of_subset hK hle) ⟨f, hf, hi⟩

/-- The internal powerset of ω has cardinality K. -/
def ContinuumIn (N : Set ZFSet.{u}) [TransitiveModel N] (K : ZFSet.{u}) : Prop :=
  K ∈ N ∧ IsCardinalIn N K ∧
  HasInjectionIn N K (TransitiveModel.powersetIn N omega) ∧
  HasInjectionIn N (TransitiveModel.powersetIn N omega) K

theorem minimum_continuum_iff : MinimumIn N Eq K ↔ ContinuumIn N K := by
  have hm : omegaFunsIn N ∈ N := omegaFunsIn_mem
  have hp := TransitiveModel.powersetIn_mem (M := N) TransitiveModel.omega_mem
  rw [minimum_eq_iff]
  constructor
  · rintro ⟨hK, hk, hi, hlo⟩
    exact ⟨hK, hk, hasInjectionIn_trans hK hm hp (inject_of_minimal hK hk.1 hm hlo) baire_to_power,
      hasInjectionIn_trans hp hm hK power_to_baire hi⟩
  · rintro ⟨hK, hk, hi, hj⟩
    have h := hasInjectionIn_trans hK hp hm hi power_to_baire
    refine ⟨hK, hk, hasInjectionIn_trans hm hp hK baire_to_power hj, fun a ha he => ?_⟩
    exact hk.2 a ha (hasInjectionIn_trans hK hm (TransitiveModel.trans hK ha) h he)

theorem minimum_aleph2_iff :
    MinimumIn N Eq (aleph2In N) ↔ ContinuumEqAleph2In N := by
  rw [minimum_continuum_iff]
  exact ⟨fun h => h.2.2, fun h => ⟨aleph2In_mem, isCardinalIn_aleph2In, h⟩⟩

end TopologyByExample.Forcing.Reflection
