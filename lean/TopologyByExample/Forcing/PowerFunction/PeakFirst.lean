/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
public import TopologyByExample.Forcing.AddOmegaTwo.Closed
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.PowerFunction.CountableBound
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Preservation.Cardinals
import TopologyByExample.Forcing.Preservation.PowerSetNames

/-!
# Raising the power of `ℵ₂`

The first step towards a model with `2^ℵ₁ < 2^𝔠`. Adding many subsets of `ω₂` to a model of the
axiom of constructibility preserves cardinals and gives `2^ℵ₂` a large value, while a smaller
cardinal `κ` above `ℵ_ω` still satisfies `κ^ℵ₁ = κ`.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open scoped Cardinal Ordinal

section Cardinals

variable (M : CTM.{u}) (hp : PowerOneLeTwoIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
  {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)

/-- `Add(ω₂, Λ)` adds no new sequences of length less than `ω₂`. -/
theorem addOmega2Poset_shortSequences : ShortSequences M.carrier
    (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier (aleph2In M.carrier) :=
  (addOmega2Poset_closedBelow hΛ).sequences aleph2In_mem isOrdinal_aleph2In hG

include hp

/-- If `2 ^ ℵ₁ = ℵ₂`, then `Add(ω₂, Λ)` preserves all cardinals. -/
theorem addOmega2Poset_preserves_cardinals_of_power {θ : ZFSet.{u}} (hθ : θ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier θ) :
    IsCardinalIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier θ :=
  kappaCC_shortSequences_preserves_cardinals M _ aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) (addOmega2Poset_hasKappaCC_of_power hp hΛ) hG
    (addOmega2Poset_shortSequences M hΛ hG) hθ hc

/-- If `2 ^ ℵ₁ = ℵ₂`, then `Add(ω₂, Λ)` preserves the cardinal successors. -/
theorem addOmega2Poset_preserves_cardSuccIn_of_power {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκ : ZFSet.IsOrdinal κ) :
    cardSuccIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier κ = cardSuccIn M.carrier κ :=
  kappaCC_shortSequences_cardSuccIn_eq M _ aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) (addOmega2Poset_hasKappaCC_of_power hp hΛ) hG
    (addOmega2Poset_shortSequences M hΛ hG) hκM hκ

/-- Under 2^ℵ₁ = ℵ₂, Add(ω₂, Λ) preserves `alephNatIn M n` for all `n : ℕ`. -/
theorem addOmega2Poset_preserves_alephNat_of_power (n : ℕ) :
    alephNatIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier n = alephNatIn M.carrier n :=
  kappaCC_shortSequences_alephNatIn_eq M _ aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2) (addOmega2Poset_hasKappaCC_of_power hp hΛ) hG
    (addOmega2Poset_shortSequences M hΛ hG) n

/-- Under 2^ℵ₁ = ℵ₂, Add(ω₂, Λ) preserves `alephOmegaIn M`. -/
theorem addOmega2Poset_preserves_alephOmega_of_power :
    alephOmegaIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier = alephOmegaIn M.carrier :=
  alephOmegaIn_eq_of_alephNatIn (addOmega2Poset_preserves_alephNat_of_power M hp hΛ hG)

end Cardinals

/-- Raise the power at ℵ₂ while keeping a smaller cardinal closed under ℵ₁ powers.
The predicate W records any further conclusion about this extension. -/
theorem exists_ctm_peak_first_from (M : CTM.{u}) (hCH : CHIn M.carrier)
    (hp : PowerOneLeTwoIn M.carrier) {κ Λ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hΛ : Λ ∈ M.carrier) (hΛcard : IsCardinalIn M.carrier Λ)
    (hSub : alephOmegaIn M.carrier ⊆ κ)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ)
    (W : CTM.{u} → Prop)
    (hw : ∀ G, ∀ hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G, W (M.extend _ hG)) :
    ∃ N : CTM.{u}, CHIn N.carrier ∧ W N ∧ κ ∈ N.carrier ∧ Λ ∈ N.carrier ∧
      IsCardinalIn N.carrier κ ∧ IsCardinalIn N.carrier Λ ∧ alephOmegaIn N.carrier ⊆ κ ∧
      cardSuccIn N.carrier (cardSuccIn N.carrier (alephOmegaIn N.carrier)) =
        cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)) ∧
      HasInjectionIn N.carrier (TransitiveModel.funsIn N.carrier (aleph1In N.carrier) κ) κ ∧
      HasInjectionIn N.carrier Λ (TransitiveModel.powersetIn N.carrier (aleph2In N.carrier)) := by
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let δ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hδ : δ ∈ M.carrier := cardSuccIn_mem hA
  have hd : IsCardinalIn M.carrier δ := isCardinalIn_cardSuccIn hA
  let P := addOmega2Poset M.carrier Λ hΛ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  refine ⟨N, countablyClosed_preserves_chIn M P (addOmega2Poset_countablyClosed hΛ)
    hG hCH, hw G hG, hMN hκ, hMN hΛ,
    addOmega2Poset_preserves_cardinals_of_power M hp hΛ hG hκ hc,
    addOmega2Poset_preserves_cardinals_of_power M hp hΛ hG hΛ hΛcard, ?_, ?_, ?_,
    addOmega2Poset_adds_kappa_subsets M hΛ hG
      (addOmega2Poset_preserves_alephNat_of_power M hp hΛ hG 2)⟩
  · rw [addOmega2Poset_preserves_alephOmega_of_power M hp hΛ hG]
    exact hSub
  · rw [addOmega2Poset_preserves_alephOmega_of_power M hp hΛ hG,
      addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG hA isOrdinal_alephOmegaIn]
    exact addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG hδ hd.1
  · have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    rw [countablyClosed_aleph1In_eq M P (addOmega2Poset_countablyClosed hΛ) hG]
    have hF := TransitiveModel.funsIn_mem (hMN h1) (hMN hκ)
    refine hasInjectionIn_trans hF (hMN (TransitiveModel.funsIn_mem h1 hκ)) (hMN hκ)
      (hasInjectionIn_of_subset hF ?_) (hpow.in_larger_model hMN)
    intro f hf
    obtain ⟨hfN, hfunc⟩ := (TransitiveModel.mem_funsIn (hMN h1) (hMN hκ)).mp hf
    exact (TransitiveModel.mem_funsIn h1 hκ).mpr
      ⟨(addOmega2Poset_shortSequences M hΛ hG).mem aleph1In_mem_aleph2In hκ hfN hfunc, hfunc⟩

/-- A ground for the next forcing, with a large power at ℵ₂ and
κ^ℵ₁ = κ for a smaller cardinal κ above ℵ_ω. -/
theorem exists_ctm_peak_first :
    ∃ M : CTM.{u}, CHIn M.carrier ∧ Singular.OldBound M.carrier ∧
      ∃ κ ∈ M.carrier, ∃ Λ ∈ M.carrier,
      IsCardinalIn M.carrier κ ∧ IsCardinalIn M.carrier Λ ∧ κ ∈ Λ ∧
      alephOmegaIn M.carrier ⊆ κ ∧
      cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)) = κ ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ ∧
      HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let δ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hδ : δ ∈ M.carrier := cardSuccIn_mem hA
  have hd : IsCardinalIn M.carrier δ := isCardinalIn_cardSuccIn hA
  have hSubδ : alephOmegaIn M.carrier ⊆ δ :=
    hd.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  let κ := cardSuccIn M.carrier δ
  have hκ : κ ∈ M.carrier := cardSuccIn_mem hδ
  obtain ⟨hReg, hωκ⟩ := isRegularCardinalIn_cardSuccIn hδ hd
    (fun _ hx ↦ hSubδ (alephNatIn_subset_alephOmegaIn 0 hx))
  have hSub : alephOmegaIn M.carrier ⊆ κ :=
    fun _ hx ↦ hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hδ hd.1) (hSubδ hx)
  let Λ := cardSuccIn M.carrier κ
  have hΛ : Λ ∈ M.carrier := cardSuccIn_mem hκ
  have hκΛ := mem_cardSuccIn_of_isOrdinal hκ hReg.1.1
  have hΛcard := isCardinalIn_cardSuccIn hκ
  have h1κ : aleph1In M.carrier ∈ κ := hSub (alephNatIn_mem_alephOmegaIn 1)
  have hpow := hasInjectionIn_funsIn_of_gch_regular hGCH hκ hReg hωκ h1κ hκ
    (hasInjectionIn_refl hκ)
  obtain ⟨N, hCH, ho, hk, hl, hck, hcl, hΩ, he, hpinj, hL⟩ := exists_ctm_peak_first_from M
    (gchIn_implies_chIn hGCH) (powerOneLeTwoIn_of_gch hGCH) hκ hReg.1 hΛ hΛcard
    hSub hpow (fun N ↦ Singular.OldBound N.carrier)
    (fun _ hG ↦ Singular.oldBound_closed M _ (addOmega2Poset_countablyClosed hΛ) hG
      (Singular.oldBound_of_gch hGCH))
  exact ⟨N, hCH, ho, κ, hk, Λ, hl, hck, hcl, hκΛ, hΩ, he, hpinj, hL⟩

assert_standard_axioms exists_ctm_peak_first_from
assert_standard_axioms exists_ctm_peak_first

end TopologyByExample.Forcing
