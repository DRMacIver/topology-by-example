/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.Preservation
public import TopologyByExample.Forcing.SmallSplitting.Power
public import TopologyByExample.Forcing.ConvergenceModels.LastStep
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Examples.SigmaCentredPart1
import TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Splitting columns after a Souslin tree when the continuum is a successor

For a continuum of size `κ⁺`, tests of size at most `κ` suffice for splitting
columns provided `2 ^ κ` is at most the continuum. A ccc order of size at most
`κ` adding no reals preserves both requirements. In particular this applies to
the last Souslin tree when the continuum is `ℵ₃`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- At a successor continuum the small sets are precisely those of size at most `κ`. -/
theorem not_continuum_le_iff_of_succ (hκ : κ ∈ M)
    (hlo : HasInjectionIn M (cardSuccIn M κ) (powersetIn M ZFSet.omega))
    (hhi : HasInjectionIn M (powersetIn M ZFSet.omega) (cardSuccIn M κ))
    {C : ZFSet.{u}} (hC : C ∈ M) :
    ¬ HasInjectionIn M (powersetIn M ZFSet.omega) C ↔ HasInjectionIn M C κ := by
  have hR : powersetIn M ZFSet.omega ∈ M := powersetIn_mem omega_mem
  have hsucc := cardSuccIn_mem hκ
  constructor
  · intro h
    by_contra h'
    exact h (hasInjectionIn_trans hR hsucc hC hhi
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hC hκ h'))
  · intro h h'
    exact not_hasInjectionIn_cardSuccIn hκ
      (hasInjectionIn_trans hsucc hC hκ (hasInjectionIn_trans hsucc hR hC hlo h') h)

/-- Splitting columns produces testing families bounded by the predecessor of the continuum. -/
theorem SplittingColumnsIn.boundedTestsIn (h : SplittingColumnsIn M) (hκ : κ ∈ M)
    (hlo : HasInjectionIn M (cardSuccIn M κ) (powersetIn M ZFSet.omega))
    (hhi : HasInjectionIn M (powersetIn M ZFSet.omega) (cardSuccIn M κ)) :
    BoundedTestsIn M κ := by
  intro F hF K hK hf hk hd
  obtain ⟨C, hC, hCR, hs, ht⟩ := h.2 F hF K hK hf hk hd
  exact ⟨C, hC, hCR, (not_continuum_le_iff_of_succ hκ hlo hhi hC).mp hs, ht⟩

/-- The power bound and the tests give the whole splitting columns assertion. -/
theorem BoundedTestsIn.splittingColumnsIn (h : BoundedTestsIn M κ) (hκ : κ ∈ M)
    (hlo : HasInjectionIn M (cardSuccIn M κ) (powersetIn M ZFSet.omega))
    (hhi : HasInjectionIn M (powersetIn M ZFSet.omega) (cardSuccIn M κ))
    (hpow : HasInjectionIn M (powersetIn M κ) (powersetIn M ZFSet.omega)) :
    SplittingColumnsIn M := by
  constructor
  · intro S hS _ hs
    exact hasInjectionIn_trans (powersetIn_mem hS) (powersetIn_mem hκ)
      (powersetIn_mem omega_mem)
      (hasInjectionIn_powersetIn_of_hasInjectionIn hS hκ
        ((not_continuum_le_iff_of_succ hκ hlo hhi hS).mp hs)) hpow
  · intro F hF K hK hf hk hd
    obtain ⟨C, hC, hCR, hs, ht⟩ := h F hF K hK hf hk hd
    exact ⟨C, hC, hCR, (not_continuum_le_iff_of_succ hκ hlo hhi hC).mpr hs, ht⟩

end Ground

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- For a successor continuum, small ccc forcing adding no reals preserves the power
bound and bounded tests, and hence gives splitting columns in the extension. -/
theorem BoundedTestsIn.splittingColumnsIn_extend {κ : ZFSet.{u}} (h : BoundedTestsIn M.carrier κ)
    (hκ : κ ∈ M.carrier) (hcard : IsCardinalIn M.carrier κ) (hωκ : ZFSet.omega ⊆ κ)
    (hlo : HasInjectionIn M.carrier (cardSuccIn M.carrier κ) (powersetIn M.carrier ZFSet.omega))
    (hhi : HasInjectionIn M.carrier (powersetIn M.carrier ZFSet.omega) (cardSuccIn M.carrier κ))
    (hpow : HasInjectionIn M.carrier (powersetIn M.carrier κ) (powersetIn M.carrier ZFSet.omega))
    (hPκ : HasInjectionIn M.carrier P.P κ) (hcc : HasCCC M.carrier P)
    (hreal : ∀ H, ∀ hH : IsGeneric P H, powersetIn (M.extend P hH).carrier ZFSet.omega =
      powersetIn M.carrier ZFSet.omega)
    (hG : IsGeneric P G) : SplittingColumnsIn (M.extend P hG).carrier := by
  have hsub := subset_genericExtension P hG.one_mem
  have hs := ccc_cardSuccIn_eq M P hcc hG hκ hcard
  refine (h.extend hκ hcard hωκ hPκ hreal hG).splittingColumnsIn (hsub hκ) ?_ ?_ ?_
  · rw [hs, hreal G hG]
    obtain ⟨i, hi, hii⟩ := hlo
    exact ⟨i, hsub hi, hii⟩
  · rw [hs, hreal G hG]
    obtain ⟨i, hi, hii⟩ := hhi
    exact ⟨i, hsub hi, hii⟩
  · rw [hreal G hG]
    obtain ⟨i, hi, hii⟩ := hpow
    exact hasInjectionIn_trans (powersetIn_mem (hsub hκ)) (hsub (powersetIn_mem hκ))
      (hsub (powersetIn_mem omega_mem)) (b3_powerset_le_ground_of_inj M P hG hκ hcard hωκ hPκ)
      ⟨i, hsub hi, hii⟩

/-- The last tree preserves splitting columns at continuum `ℵ₃`. -/
theorem splittingColumnsIn_souslin_aleph3 (h : BoundedTestsIn M.carrier (aleph2In M.carrier))
    (hc : ContinuumEqAleph3In M.carrier) (hp : PowerAleph2LeContinuumIn M.carrier)
    {S : ZFSet.{u}} (hS : S ∈ M.carrier) (hT : IsBinarySouslinTreeIn M.carrier S)
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G) :
    SplittingColumnsIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier := by
  have hsmall : HasInjectionIn M.carrier S (aleph2In M.carrier) :=
    hasInjectionIn_trans hS aleph1In_mem aleph2In_mem (souslinTree_small hS hT)
      (hasInjectionIn_of_subset aleph1In_mem
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  exact h.splittingColumnsIn_extend aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) hc.1 hc.2 hp hsmall (b3SouslinTreePoset_hasCCC S hS hT)
    (fun _ hH ↦ souslinTree_powersetIn_omega_eq M hS hT hH) hG

end TopologyByExample.Forcing.SplittingColumns

assert_standard_axioms TopologyByExample.Forcing.SplittingColumns.splittingColumnsIn_souslin_aleph3
