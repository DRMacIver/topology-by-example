/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AlphaModels.HittingIn
public import TopologyByExample.Forcing.LongHitting.Effects
public import TopologyByExample.Forcing.Principles.BoundingContinuum
public import TopologyByExample.Forcing.SmallSplitting.Power
import TopologyByExample.Forcing.Cardinals.Dominating
import TopologyByExample.Forcing.FiniteNorm.Unbounded
import TopologyByExample.Forcing.Tall.Narrow

/-!
# The continuum and the bounding number

The early stages have at most `ℵ₂` reals. In the final extension, the continuum and the bounding
number are both `ℵ₃`. This makes the reals of any proper initial stage small enough for the
diagonal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.LongHitting

open Forcing Forcing.TransitiveModel

namespace Schedule

variable {M : CTM.{u}} {B : ZFSet.{u}} (s : Schedule M B) {G : Set ZFSet.{u}}
  (hG : IsGeneric s.poset G)

/-- Each initial segment has at most `ℵ₂` reals. -/
theorem early_bound
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) {α : ZFSet.{u}} (hα : α ∈ (frame M).L) :
    let V := (M.extend _ ((frame M).isGeneric_stage s.mem s.func hα hG)).carrier
    HasInjectionIn V (powersetIn V ZFSet.omega) (aleph2In M.carrier) := by
  have hK := (frame M).isGeneric_stage s.mem s.func hα hG
  have h := (ccc_aleph2_poset_pow1To2_of_pow1To2 M _ (s.before α hα)
    (conds_le hα) hp hK).1
  rwa [ccc_aleph2In_eq M _ (s.before α hα) hK] at h

/-- The bounding and meagre covering numbers exceed `ℵ₂`. -/
theorem bounds :
    let V := (M.extend _ hG).carrier
    BelowBoundingIn V (aleph2In V) ∧ ¬ MeagreCoveringEqAleph1In V := by
  let V := (M.extend _ hG).carrier
  obtain ⟨hb, hc⟩ := FSFrame.no_small_unbounded_or_cover aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) Tall.limit Tall.bound s.ccc (fun _ ↦ s.addsReals) hG
  have h2 : aleph2In V = aleph2In M.carrier := ccc_aleph2In_eq M _ s.ccc hG
  constructor
  · exact fun F hF hu hi ↦ hb F hF (h2 ▸ hi) hu
  · rintro ⟨F, hF, hi, ht, h⟩
    refine hc F hF ?_ ht h
    rw [← h2]
    exact hasInjectionIn_trans hF aleph1In_mem aleph2In_mem hi
      (hasInjectionIn_of_subset aleph1In_mem
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))

/-- In particular, the bounding number exceeds `ℵ₁`. -/
theorem not_bounding : ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier := by
  rintro ⟨F, hF, hi, hu⟩
  exact (s.bounds hG).1 F hF hu (hasInjectionIn_trans hF aleph1In_mem aleph2In_mem hi
    (hasInjectionIn_of_subset aleph1In_mem
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))

/-- The continuum, the power of `ℵ₂` and the bounding number agree. -/
theorem powers (hp : HasInjectionIn M.carrier
    (powersetIn M.carrier (aleph2In M.carrier)) (aleph3In M.carrier)) :
    let V := (M.extend _ hG).carrier
    ContinuumGtAleph2In V ∧ PowerAleph2LeContinuumIn V ∧ BoundingNumberEqContinuumIn V := by
  let V := (M.extend _ hG).carrier
  have h₂ := aleph2In_mem (M := V)
  have h₃ := aleph3In_mem (M := V)
  have hw := omega_mem (M := V)
  have hb : BelowBoundingIn V (aleph2In V) := (s.bounds hG).1
  have hP := Tall.preserve_power hp s.ccc Tall.conds_le hG
  have hC : ContinuumGtAleph2In V := fun hi ↦
    hb _ omegaFunsIn_mem FiniteNorm.isUnboundedIn_omegaFunsIn
      (hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem hw) h₂
        rnd_hasInjectionIn_omegaFunsIn_powerset hi)
  refine ⟨hC, hasInjectionIn_trans (powersetIn_mem h₂) h₃ (powersetIn_mem hw) hP
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem hw) h₂ hC), fun F hF hu ↦ ?_⟩
  have hR := hasInjectionIn_powersetIn_of_hasInjectionIn hw h₂
    (hasInjectionIn_of_subset hw (omega_subset_alephNatIn 2))
  exact hasInjectionIn_trans (powersetIn_mem hw) h₃ hF
    (hasInjectionIn_trans (powersetIn_mem hw) (powersetIn_mem h₂) h₃ hR hP)
    (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hF h₂ (hb F hF hu))

end Schedule

end TopologyByExample.LongHitting
