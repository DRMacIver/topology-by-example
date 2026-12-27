/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Konig
public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Powers after a ccc forcing of size `ℵ₂`

Let GCH hold in the ground model, and let a poset have the countable chain condition and size at
most `ℵ₂`. Then in the extension `2 ^ ω` and `2 ^ ω₁` are at most `ℵ₂` and `2 ^ 𝔠 < ℵ_ω`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Under GCH, a ccc poset of size at most `ℵ₂` has at most `ℵ₂` antichains. -/
theorem hasInjectionIn_antichains_of_ccc_aleph2_gch {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M)
    (hccc : HasCCC M poset) (hPInj : HasInjectionIn M poset.P (aleph2In M))
    (hGCH : GCHIn M) :
    HasInjectionIn M (antichainsIn M poset) (aleph2In M) :=
  hasInjectionIn_antichains_of_countable_power aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH) poset hccc hPInj

/-- Forcing over `M ⊨ GCH` with any ccc poset of size `≤ ℵ₂` produces a generic extension `MG`
satisfying `𝒫^{MG}(ω) ↪ ω₂^{MG}`, `𝒫^{MG}(ω₁^{MG}) ↪ ω₂^{MG}`, and `¬ (ℵ_ω ≤ 2^𝔠)` (since `2^𝔠 ≤
ℵ₃ < ℵ_ω`). -/
theorem ccc_aleph2_poset_cardinal_bounds (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset)
    (hPInj : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) ∧
    HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    ¬ PowerContinuumGeAlephOmegaIn MG := by
  intro MG
  have hMN : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  -- `2 ^ κ ≤ (ℵ₂ ^ κ)^M` for the infinite cardinals `κ` of the ground model
  have key {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκ : IsCardinalIn M.carrier κ)
      (hωκ : ZFSet.omega ⊆ κ) (hθ : θ ∈ M.carrier)
      (h : HasInjectionIn M.carrier (funsIn M.carrier κ (aleph2In M.carrier)) θ) :
      HasInjectionIn MG (powersetIn MG κ) θ :=
    hasInjectionIn_trans (powersetIn_mem (hMN hκM)) (hMN (funsIn_mem hκM aleph2In_mem)) (hMN hθ)
      (hasInjectionIn_powersetIn_extension_funsIn M poset hG hκM hκM aleph2In_mem
        (omega_subset_alephNatIn 2) omega_mem hPInj hccc (hasInjectionIn_prod_of_bounds hκM hκ hωκ
          hκM omega_mem (hasInjectionIn_refl hκM) (hasInjectionIn_of_subset omega_mem hωκ)))
      (h.mono hMN)
  have hW := key omega_mem isCardinalIn_omega subset_rfl aleph2In_mem
    (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH)
  have h1 := key aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1) aleph2In_mem
    (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)
  have h2 := key aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2) aleph3In_mem
    (hasInjectionIn_funsIn_aleph2_aleph2_of_gch hGCH)
  have e (n : ℕ) : alephNatIn MG n = alephNatIn M.carrier n := ccc_alephNatIn_eq M poset hccc hG n
  have e1 : aleph1In MG = aleph1In M.carrier := e 1
  have e2 : aleph2In MG = aleph2In M.carrier := e 2
  rw [e1, e2]
  exact ⟨hW, h1,
    not_powerContinuumGeAlephOmegaIn_of_le (j := 2) (k := 3) (by rwa [e]) (by rwa [e, e])⟩

end TopologyByExample.Forcing
