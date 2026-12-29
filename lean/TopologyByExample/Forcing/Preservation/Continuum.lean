/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# The continuum after small ccc forcing

There are at most `ℵ₂` nice names for reals if the ground-model continuum
is at most `ℵ₂`. In particular, once an application
shows the failure of CH it does not need a separate lower bound for the continuum.

The proof was extracted from files by Claude (Anthropic's AI model) and refactored
by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- An old power set injects into the power set computed in a larger model. -/
theorem hasInjectionIn_old_powerset {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (hMN : M ⊆ N) {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn N (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn N a) := by
  refine hasInjectionIn_of_subset (hMN (TransitiveModel.powersetIn_mem ha)) fun b hb ↦ ?_
  obtain ⟨hbM, hba⟩ := (TransitiveModel.mem_powersetIn ha).mp hb
  exact (TransitiveModel.mem_powersetIn (hMN ha)).mpr ⟨hMN hbM, hba⟩

/-- If `𝔠 ≤ ℵ₂`, there are at most `ℵ₂` countable sequences in `ℵ₂`. -/
theorem hasInjectionIn_omega_aleph2 {M : Set ZFSet.{u}} [TransitiveModel M]
    (hc : HasInjectionIn M (powersetIn M ZFSet.omega) (aleph2In M)) :
    HasInjectionIn M (funsIn M ZFSet.omega (aleph2In M)) (aleph2In M) := by
  by_cases hCH : CHIn M
  · exact hasInjectionIn_funsIn_omega_aleph2_of_ch hCH
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hW
  have hWW := prod_mem hW hW
  have h2 : HasInjectionIn M (aleph2In M) (powersetIn M ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hP aleph1In_mem hCH
  exact hasInjectionIn_trans (funsIn_mem hW aleph2In_mem) (funsIn_mem hW hP) aleph2In_mem
    (hasInjectionIn_funsIn_of_codomain hW aleph2In_mem hP h2)
    (hasInjectionIn_trans (funsIn_mem hW hP) (powersetIn_mem hWW) aleph2In_mem
      (hasInjectionIn_funsIn_powersetIn hW hW)
      (hasInjectionIn_trans (powersetIn_mem hWW) hP aleph2In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega) hc))

section

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
  (hccc : HasCCC M.carrier P) (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hccc hP

/-- Small ccc forcing preserves the upper bound `𝔠 ≤ ℵ₂`. -/
theorem ccc_preserves_continuum_le_aleph2
    (hc : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (aleph2In M.carrier)) :
    HasInjectionIn (M.extend P hG).carrier (powersetIn (M.extend P hG).carrier ZFSet.omega)
      (aleph2In (M.extend P hG).carrier) :=
  (ccc_aleph2In_eq M P hccc hG).symm ▸
    ch_ccc_powerset_omega_bound M P hccc aleph2In_mem (omega_subset_alephNatIn 2)
      (hasInjectionIn_omega_aleph2 hc) hP hG

/-- A ccc poset of size at most `ℵ₂` preserves `𝔠 = ℵ₂`. -/
theorem ccc_preserves_continuumEqAleph2In (hc : ContinuumEqAleph2In M.carrier) :
    ContinuumEqAleph2In (M.extend P hG).carrier := by
  refine ⟨?_, ccc_preserves_continuum_le_aleph2 hccc hP hG hc.2⟩
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  rw [ccc_aleph2In_eq M P hccc hG]
  exact hasInjectionIn_trans (hs aleph2In_mem) (hs (powersetIn_mem omega_mem))
    (powersetIn_mem omega_mem) (hc.1.in_larger_model hs) (hasInjectionIn_old_powerset hs omega_mem)

end

section CH

variable {M : CTM.{u}} (hCH : CHIn M.carrier) {P : ForcingPoset M.carrier}
  (hccc : HasCCC M.carrier P) (hP : HasInjectionIn M.carrier P.P (aleph2In M.carrier))
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)

include hCH hccc hP

/-- A ccc forcing of size at most `ℵ₂` over CH forces `𝔠 ≤ ℵ₂`. -/
theorem continuum_le_aleph2_of_ccc :
    HasInjectionIn (M.extend P hG).carrier (powersetIn (M.extend P hG).carrier ZFSet.omega)
      (aleph2In (M.extend P hG).carrier) :=
  ccc_preserves_continuum_le_aleph2 hccc hP hG
    (hasInjectionIn_trans (powersetIn_mem omega_mem) aleph1In_mem aleph2In_mem hCH
      (hasInjectionIn_of_subset aleph1In_mem
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))

/-- A small ccc extension of a model of CH in which CH fails satisfies `𝔠 = ℵ₂`. -/
theorem continuumEqAleph2In_of_ccc (h : ¬ CHIn (M.extend P hG).carrier) :
    ContinuumEqAleph2In (M.extend P hG).carrier :=
  ⟨hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem h,
    continuum_le_aleph2_of_ccc hCH hccc hP hG⟩

end CH

end TopologyByExample.Forcing
