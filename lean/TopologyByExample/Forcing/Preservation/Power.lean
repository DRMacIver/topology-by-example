/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Iteration.FiniteSupport.PowerBounds

/-!
# The continuum and the power of the first uncountable cardinal

For ccc forcing of size at most ℵ₂ over a model of `2^ℵ₁ = ℵ₂`, failure of CH
in the extension already determines both powers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  (hccc : HasCCC M.carrier P) (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hccc hP

/-- Only the ground-model power at `ℵ₁` is used for the two upper bounds. -/
theorem ccc_continuum_and_power_of_pow1To2
    (hp : HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier)) (h : ¬ CHIn (M.extend P hG).carrier) :
    ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier := by
  obtain ⟨hc, hω⟩ := ccc_aleph2_poset_pow1To2_of_pow1To2 M P hccc hP hp hG
  have hl := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
    (powersetIn_mem omega_mem) aleph1In_mem h
  exact ⟨⟨hl, hc⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
    aleph2In_mem (powersetIn_mem omega_mem) hω hl⟩

/-- The frequent case where the ground satisfies GCH. -/
theorem ccc_continuum_and_power (hg : GCHIn M.carrier) (h : ¬ CHIn (M.extend P hG).carrier) :
    ContinuumEqAleph2In (M.extend P hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend P hG).carrier :=
  ccc_continuum_and_power_of_pow1To2 hccc hP hG
    (hg _ aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) h

end TopologyByExample.Forcing
