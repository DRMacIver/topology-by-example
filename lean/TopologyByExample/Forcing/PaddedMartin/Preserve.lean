/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.TowerFamilyModels
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A large tower family after a cardinal-preserving extension

If the initial tower number is the continuum and the extension does not increase the size
of the continuum, the ground binary tower still has more branches than there are reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerFamily

open TransitiveModel

/-- An old tower family witnesses the large tower family principle in any cardinal-preserving
extension in which the continuum stays at most the height of the tree. -/
theorem KeepsCardinals.largeTowerFamilyIn_of_limit {M N : CTM.{u}} {κ : ZFSet.{u}}
    (h : KeepsCardinals M N) (ht : TowerNumberEqContinuumIn M.carrier)
    (hκ : κ ∈ M.carrier) (ho : IsLimitOrdinal κ)
    (hlt : ∀ γ ∈ κ, ¬ HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) γ)
    (hc : HasInjectionIn N.carrier (powersetIn N.carrier ZFSet.omega) κ) :
    LargeTowerFamilyIn N.carrier := by
  obtain ⟨A, hA, B, hB, hAB, hi⟩ := exists_isTowerFamilyIn ht hκ ho.1 ho.2.2 hlt
  refine ⟨A, h.subset hA, B, h.subset hB, hAB _, fun hBi ↦ ?_⟩
  have hi' := h.injection B hB κ hκ (hasInjectionIn_trans (h.subset hB)
    (powersetIn_mem omega_mem) (h.subset hκ) hBi hc)
  have hPκ := powersetIn_mem hκ
  exact not_hasSurjectionIn_powersetIn hκ (hasSurjectionIn_of_hasInjectionIn hPκ hκ
    ((mem_powersetIn hκ).mpr ⟨hκ, fun _ h ↦ h⟩) (hasInjectionIn_trans hPκ hB hκ hi hi'))

/-- In particular a ground model with `𝔱 = 𝔠 = ℵ₃` suffices when the final continuum injects
into the old third uncountable cardinal. -/
theorem KeepsCardinals.largeTowerFamilyIn_aleph3 {M N : CTM.{u}}
    (h : KeepsCardinals M N) (ht : TowerNumberEqContinuumIn M.carrier)
    (hgt : ContinuumGtAleph2In M.carrier)
    (hc : HasInjectionIn N.carrier (powersetIn N.carrier ZFSet.omega) (aleph3In M.carrier)) :
    LargeTowerFamilyIn N.carrier := by
  have hκ := aleph3In_mem (M := M.carrier)
  refine h.largeTowerFamilyIn_of_limit ht hκ
    (isLimitOrdinal_of_isCardinalIn hκ isCardinalIn_aleph3In (omega_subset_alephNatIn 3)) ?_ hc
  exact fun γ hγ hi ↦ hgt (hasInjectionIn_trans (powersetIn_mem omega_mem)
    (TransitiveModel.trans hκ hγ) aleph2In_mem hi
    (hasInjectionIn_of_mem_cardSuccIn aleph2In_mem hγ))

end TopologyByExample.Forcing.TowerFamily

assert_standard_axioms
  TopologyByExample.Forcing.TowerFamily.KeepsCardinals.largeTowerFamilyIn_aleph3
