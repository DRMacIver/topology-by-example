/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSubsets
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# The continuum in a ccc extension

* `hasInjectionIn_antichainsIn_funsIn`: a ccc poset of size at most `κ` has at most `κ ^ ω`
  antichains.
* `b3_ch_ccc_powerset_omega_bound`: a ccc poset of size at most `κ`, where `κ ^ ω = κ`, forces
  `𝔠 ≤ κ`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A ccc poset of size at most `κ` has at most `κ ^ ω` antichains. -/
theorem hasInjectionIn_antichainsIn_funsIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hCCC : HasCCC M poset) {κ : ZFSet.{u}} (hκM : κ ∈ M)
    (hωκ : ZFSet.omega ⊆ κ) (hP : HasInjectionIn M poset.P κ) :
    HasInjectionIn M (antichainsIn M poset) (funsIn M ZFSet.omega κ) := by
  have hA := antichainsIn_mem poset
  refine hasInjectionIn_trans hA (cntSubsetsIn_mem poset.P_mem) (funsIn_mem omega_mem hκM)
    (hasInjectionIn_of_subset hA fun A h ↦ ?_)
    (hasInjectionIn_cntSubsetsIn_funsIn hκM hωκ poset.P_mem hP)
  obtain ⟨hAM, hAa⟩ := (mem_antichainsIn poset).mp h
  exact (mem_cntSubsetsIn poset.P_mem).mpr ⟨hAM, hAa.1, hCCC A hAM hAa⟩

/-- If a ccc poset has size at most `κ`, and `κ ^ ω = κ`, then there are at most `κ` subsets of `ω`
in the generic extension. -/
theorem b3_ch_ccc_powerset_omega_bound (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hCCC : HasCCC M.carrier poset) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hWκ : ZFSet.omega ⊆ κ)
    (hFunsκ : HasInjectionIn M.carrier (funsIn M.carrier ZFSet.omega κ) κ)
    (hPInj : HasInjectionIn M.carrier poset.P κ) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    HasInjectionIn (M.extend poset hG).carrier
      (powersetIn (M.extend poset hG).carrier ZFSet.omega) κ := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hA := antichainsIn_mem poset
  have hF := funsIn_mem hω hA
  have hsub : M.carrier ⊆ (M.extend poset hG).carrier :=
    subset_genericExtension poset hG.one_mem
  exact hasInjectionIn_trans (powersetIn_mem omega_mem) (hsub hF) (hsub hκM)
    (ccc_powersetIn_injects_funsIn_antichains M poset hG hω)
    ((hasInjectionIn_trans hF (funsIn_mem hω hκM) hκM (hasInjectionIn_funsIn_of_codomain hω hA hκM
      (hasInjectionIn_trans hA (funsIn_mem hω hκM) hκM
        (hasInjectionIn_antichainsIn_funsIn poset hCCC hκM hWκ hPInj) hFunsκ))
      hFunsκ).in_larger_model hsub)

end TopologyByExample.Forcing
