/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Konig
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Model.Countable
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Adding `ℵ_ω` Cohen reals

In the extension by `Add(ω, ℵ_ω)` the continuum is at least `ℵ_ω`; if GCH holds in the ground
model, then `2 ^ ℵ₁ = 𝔠` in the extension. This gives countable transitive models of `ℵ_ω ≤ 𝔠`, of
`ℵ₂ < 𝔠` and of `ℵ_ω ≤ 2^𝔠`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Forcing with `Add(ω, ℵ_ω)` over any `M : CTM` yields a model
satisfying `ℵ_ω ≤ 𝔠`, `ℵ₂ < 𝔠`, and `ℵ_ω ≤ 2^𝔠`. -/
theorem cohenPoset_alephOmega_axioms (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) G) :
    let MG := (M.extend (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) hG).carrier
    ContinuumGeAlephOmegaIn MG ∧ ContinuumGtAleph2In MG ∧ PowerContinuumGeAlephOmegaIn MG := by
  have : TransitiveModel M.carrier := M.model
  let poset := cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hccc := cohenPoset_hasCCC (M := M.carrier) (alephOmegaIn_mem (M := M.carrier))
  have hAOeq : alephOmegaIn MG = alephOmegaIn M.carrier := ccc_alephOmegaIn_eq M poset hccc hG
  have hInj : HasInjectionIn MG (alephOmegaIn MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    rw [hAOeq]
    exact cohenPoset_hasInjectionIn_powersetIn_omega M alephOmegaIn_mem hG
  have hPowWM : TransitiveModel.powersetIn MG ZFSet.omega ∈ MG :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hGt2 : ContinuumGtAleph2In MG := by
    intro hPow2
    have h3Inj : HasInjectionIn MG (aleph3In MG) (aleph2In MG) :=
      hasInjectionIn_trans (aleph3In_mem (M := MG)) hPowWM (aleph2In_mem (M := MG))
        (hasInjectionIn_trans (aleph3In_mem (M := MG)) (alephOmegaIn_mem (M := MG)) hPowWM
          (hasInjectionIn_of_subset (aleph3In_mem (M := MG)) (alephNatIn_subset_alephOmegaIn 3))
          hInj)
        hPow2
    exact not_hasInjectionIn_cardSuccIn (M := MG) (aleph2In_mem (M := MG)) h3Inj
  have hPowGe : PowerContinuumGeAlephOmegaIn MG :=
    hasInjectionIn_trans (alephOmegaIn_mem (M := MG)) hPowWM
      (TransitiveModel.powersetIn_mem hPowWM) hInj (hasInjectionIn_self_powersetIn hPowWM)
  exact ⟨hInj, hGt2, hPowGe⟩

/-- If `M` satisfies GCH, then `2 ^ ℵ₁ = 𝔠` in the extension of `M` by `Add(ω, ℵ_ω)`. -/
theorem cohenPoset_alephOmega_powerAleph1EqContinuum (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) G) :
    PowerAleph1EqContinuumIn
      (M.extend (cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem) hG).carrier := by
  let poset := cohenPoset M.carrier (alephOmegaIn M.carrier) alephOmegaIn_mem
  let N := (M.extend poset hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension poset hG.one_mem
  have hccc := cohenPoset_hasCCC (M := M.carrier) alephOmegaIn_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hΩ : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  have h1Ω := hasInjectionIn_of_subset h1 (alephNatIn_subset_alephOmegaIn (M := M.carrier) 1)
  have hωΩ : ZFSet.omega ⊆ alephOmegaIn M.carrier := alephNatIn_subset_alephOmegaIn 0
  have hΩN : alephOmegaIn N = alephOmegaIn M.carrier := ccc_alephOmegaIn_eq M poset hccc hG
  have hS : cardSuccIn N (alephOmegaIn M.carrier) = cardSuccIn M.carrier (alephOmegaIn M.carrier) :=
    ccc_cardSuccIn_eq M poset hccc hG hΩ isCardinalIn_alephOmegaIn
  -- `2 ^ ℵ₁ ≤ (ℵ_ω ^ ℵ₁)^M = ℵ_ω⁺`, and by König's theorem `ℵ_ω⁺ ≤ 2 ^ ω`
  have hle : HasInjectionIn N (TransitiveModel.powersetIn N (aleph1In M.carrier))
      (cardSuccIn M.carrier (alephOmegaIn M.carrier)) :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN h1))
      (hMN (TransitiveModel.funsIn_mem h1 hΩ)) (hMN (cardSuccIn_mem hΩ))
      (hasInjectionIn_powersetIn_extension_funsIn M poset hG h1 h1 hΩ hωΩ hω
        (hasInjectionIn_cohenPoset_card hΩ isCardinalIn_alephOmegaIn hωΩ) hccc
        (hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In omega_subset_aleph1In h1 hω
          (hasInjectionIn_refl h1) (hasInjectionIn_of_subset hω omega_subset_aleph1In)))
      ((hasInjectionIn_funsIn_of_gch hGCH hΩ isCardinalIn_alephOmegaIn hωΩ h1 hΩ h1Ω
        (hasInjectionIn_refl hΩ)).mono hMN)
  have hge : HasInjectionIn N (cardSuccIn N (alephOmegaIn N))
      (TransitiveModel.powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) alephOmegaIn_mem
      (konig_not_hasInjectionIn_powersetIn_omega_alephOmegaIn (cohenPoset_alephOmega_axioms M hG).1)
  rw [hΩN, hS] at hge
  rw [← ccc_aleph1In_eq M poset hccc hG] at hle
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
    (hMN (cardSuccIn_mem hΩ)) (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hle hge

/-- Model existence for `ℵ_ω ≤ 𝔠`, `ℵ₂ < 𝔠`, and `ℵ_ω ≤ 2^𝔠`. -/
theorem exists_ctm_cohen_alephOmega :
    ∃ M : CTM.{u}, ContinuumGeAlephOmegaIn M.carrier ∧ ContinuumGtAleph2In M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  let poset := cohenPoset M₀.carrier (alephOmegaIn M₀.carrier) alephOmegaIn_mem
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  exact ⟨M₀.extend poset hG, cohenPoset_alephOmega_axioms M₀ hG⟩

/-- Model existence for `ℵ_ω ≤ 𝔠`. -/
theorem exists_ctm_continuumGeAlephOmega : ∃ M : CTM.{u}, ContinuumGeAlephOmegaIn M.carrier :=
  let ⟨M, h, _, _⟩ := exists_ctm_cohen_alephOmega.{u}; ⟨M, h⟩

/-- Model existence for `ℵ₂ < 𝔠`. -/
theorem exists_ctm_continuumGtAleph2 : ∃ M : CTM.{u}, ContinuumGtAleph2In M.carrier :=
  let ⟨M, _, h, _⟩ := exists_ctm_cohen_alephOmega.{u}; ⟨M, h⟩

/-- Model existence for `ℵ_ω ≤ 2^𝔠`. -/
theorem exists_ctm_powerContinuumGeAlephOmega :
    ∃ M : CTM.{u}, PowerContinuumGeAlephOmegaIn M.carrier :=
  let ⟨M, _, _, h⟩ := exists_ctm_cohen_alephOmega.{u}; ⟨M, h⟩

end TopologyByExample.Forcing
