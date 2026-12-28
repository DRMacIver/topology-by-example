/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.Closed
public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# GCH after a small forcing

Let `μ` be a regular uncountable cardinal of a model of GCH. If a poset has size at most `μ` and the
`μ`-chain condition, then the extension satisfies `2 ^ κ = κ⁺` for all cardinals `κ` with `κ⁺ ≥ μ`.
So GCH holds in the extension if the poset adds no new sequences of the shorter lengths. Cases are:

* `ccc_small_preserves_gchIn`: ccc posets of size at most `ℵ₁`, among them the countable posets
  (`countable_forcing_preserves_gchIn`);
* `countablyClosed_aleph2CC_small_preserves_gchIn`: countably closed posets of size at most `ℵ₂`
  with the `ℵ₂`-chain condition.

This file was written by Gemini (Google's AI model), Codex (OpenAI's AI model) and Claude
(Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- **GCH after a small forcing.** Let `μ` be a regular uncountable cardinal in a model of GCH, and
let `P` have size at most `μ` and the `μ`-chain condition. Suppose that for every infinite cardinal
`κ` with `κ⁺ < μ` the forcing adds no new sequences of length at most `κ`. Then GCH holds in the
extension. -/
theorem kappaCC_small_preserves_gchIn (M : CTM.{u}) (P : ForcingPoset M.carrier) {μ : ZFSet.{u}}
    (hμ : μ ∈ M.carrier) (hreg : IsRegularCardinalIn M.carrier μ) (hω : ZFSet.omega ∈ μ)
    (hcc : HasKappaCC M.carrier P μ) (hP : HasInjectionIn M.carrier P.P μ)
    (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hs : ∀ κ ∈ M.carrier, IsCardinalIn M.carrier κ → ZFSet.omega ⊆ κ → cardSuccIn M.carrier κ ∈ μ →
      ShortSequences M.carrier (M.extend P hG).carrier (cardSuccIn M.carrier κ)) :
    GCHIn (M.extend P hG).carrier := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  intro κ hκ hκc hωκ
  have hκM : κ ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hκc.1).mp hκ
  have hκcM : IsCardinalIn M.carrier κ := ⟨hκc.1, fun α hα h ↦ hκc.2 α hα (h.mono hMN)⟩
  have hS := cardSuccIn_mem hκM
  have hG' := hGCH κ hκM hκcM hωκ
  have hκS := mem_cardSuccIn_of_isOrdinal hκM hκc.1
  by_cases hlt : cardSuccIn M.carrier κ ∈ μ
  · have h := hs κ hκM hκcM hωκ hlt
    rw [h.powersetIn_eq hκS hκM (hasInjectionIn_refl hκM), h.successor hκS]
    exact hG'.mono hMN
  have hμS : μ ⊆ cardSuccIn M.carrier κ := by
    rcases hreg.1.1.mem_trichotomous (isOrdinal_cardSuccIn hκM) with h | h | h
    exacts [(isOrdinal_cardSuccIn hκM).isTransitive _ h, h ▸ subset_rfl, (hlt h).elim]
  rw [hasKappaCC_cardSuccIn_eq M P hμ hreg hω hcc hG hκM hκc.1 hμS]
  by_cases hμκ : HasInjectionIn M.carrier μ κ
  · -- `|P| ≤ κ`
    exact hasInjectionIn_trans (powersetIn_mem hκ) (hMN (powersetIn_mem hκM)) (hMN hS)
      (forcing_powersetIn_bound_of_small M P hG hκM hκcM hωκ
        (hasInjectionIn_trans P.P_mem hμ hκM hP hμκ)) (hG'.mono hMN)
  · -- `κ⁺ = μ`, so that the antichains have size at most `κ`
    obtain rfl : μ = cardSuccIn M.carrier κ :=
      hμS.antisymm (fun x hx ↦ by
        rcases (isOrdinal_cardSuccIn hκM).mem_trichotomous hreg.1.1 with h | h | h
        exacts [(hlt h).elim, h ▸ hx, (hμκ (hasInjectionIn_of_mem_cardSuccIn hκM h)).elim])
    refine hasInjectionIn_trans (powersetIn_mem hκ) (hMN (funsIn_mem hκM hμ)) (hMN hμ)
      (hasInjectionIn_powersetIn_extension_funsIn M P hG hκM hκM hμ
        (hreg.1.1.isTransitive _ hω) hκM hP (fun A hA ha ↦ ?_)
        (hasInjectionIn_card_prod_self hκM hκcM hωκ))
      ((hasInjectionIn_funsIn_of_gch_regular hGCH hμ hreg hω hκS hμ (hasInjectionIn_refl hμ)).mono
        hMN)
    obtain ⟨δ, hδ, h⟩ := hcc A hA ha
    exact hasInjectionIn_trans hA (trans hμ hδ) hκM h (hasInjectionIn_of_mem_cardSuccIn hκM hδ)

/-- A ccc poset of size at most `ℵ₁` preserves GCH. -/
theorem ccc_small_preserves_gchIn (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) (hP : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hGCH : GCHIn M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    GCHIn (M.extend P hG).carrier :=
  kappaCC_small_preserves_gchIn M P aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    hccc.hasKappaCC hP hGCH hG fun κ hκM _ hωκ h ↦ by
      have hi := isCountableIn_of_mem_aleph1In h
      exact (not_hasInjectionIn_cardSuccIn hκM (hasInjectionIn_trans (cardSuccIn_mem hκM) omega_mem
        hκM hi (hasInjectionIn_of_subset omega_mem hωκ))).elim

/-- A countable poset preserves GCH. -/
theorem countable_forcing_preserves_gchIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hCnt : IsCountableIn M.carrier poset.P) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hGCH : GCHIn M.carrier) :
    GCHIn (M.extend poset hG).carrier :=
  ccc_small_preserves_gchIn M poset
    (fun _ hA ha ↦ isCountableIn_of_subset hA poset.P_mem ha.1 hCnt)
    (hasInjectionIn_trans poset.P_mem omega_mem aleph1In_mem hCnt
      (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 1))) hGCH hG

/-- A countably closed poset of size at most `ℵ₂` with the `ℵ₂`-chain condition preserves GCH. -/
theorem countablyClosed_aleph2CC_small_preserves_gchIn (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hGCH : GCHIn M.carrier)
    (hClosed : IsCountablyClosedIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    (hSize : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    GCHIn (M.extend poset hG).carrier := by
  have h := isRegularCardinalIn_alephNatIn (M := M.carrier) 1
  refine kappaCC_small_preserves_gchIn M poset aleph2In_mem h.1 h.2 hcc.hasKappaCC hSize hGCH hG
    fun κ hκM _ _ hκ2 ↦ ?_
  exact (((isCountablyClosedIn_iff_isSigmaClosed poset).mp hClosed).sequences hG).lower
    (cardSuccIn_mem hκM) ((isCardinalIn_cardSuccIn hκM).subset_of_mem_cardSuccIn aleph1In_mem
      isOrdinal_aleph1In hκ2)

end TopologyByExample.Forcing
