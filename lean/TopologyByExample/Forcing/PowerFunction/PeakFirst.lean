/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AddOmegaTwo.ChainCondition
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.PowerFunction.CountableBound
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.GchRegularBounds
import TopologyByExample.Forcing.Preservation.KappaCCCardinals

/-!
# Raising the power of `ℵ₂`

The first step towards a model with `2^ℵ₁ < 2^𝔠`. Adding many subsets of `ω₂` to a model of the
axiom of constructibility preserves cardinals and gives `2^ℵ₂` a large value, while a smaller
cardinal `κ` above `ℵ_ω` still satisfies `κ^ℵ₁ = κ`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.

The proofs that successors and small alephs are preserved adapt those in
`TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals`, written by Gemini under the same
direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open scoped Cardinal Ordinal

/-- Add(ω₂, Λ) preserves all cardinals above and including ℵ₂ under 2^ℵ₁ = ℵ₂. -/
theorem addOmega2Poset_preserves_cardinals_of_power (M : CTM.{u})
    (hp : PowerOneLeTwoIn M.carrier)
    {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)
    {θ : ZFSet.{u}} (hθ : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ)
    (h2θ : aleph2In M.carrier ⊆ θ) :
    IsCardinalIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier θ := by
  let P := addOmega2Poset M.carrier Λ hΛ
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  by_cases heq : θ = aleph2In M.carrier
  · subst θ
    refine ⟨isOrdinal_aleph2In, fun α hα hi => ?_⟩
    have hαM := TransitiveModel.trans h2 hα
    have hi' := hasInjectionIn_trans (hMN h2) (hMN hαM) (hMN h1) hi
      ((hasInjectionIn_of_mem_cardSuccIn h1 hα).in_larger_model hMN)
    obtain ⟨f, hfN, hf⟩ := hasSurjectionIn_of_hasInjectionIn (hMN h2) (hMN h1)
      aleph1In_mem_aleph2In hi'
    have hfM := closedThrough_no_new_funs M P h1 isOrdinal_aleph1In
      (omega_subset_alephNatIn 1) (addOmega2Poset_closedThrough hΛ) hG h2 hfN hf.1
    exact not_hasInjectionIn_aleph2In_aleph1In
      (hasInjectionIn_of_hasSurjectionIn h2 h1 ⟨f, hfM, hf⟩)
  · obtain ⟨hreg, hω⟩ := isRegularCardinalIn_cardSuccIn h2 isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    refine hasKappaCC_preserves_cardinals_ge M P (cardSuccIn_mem h2) hreg hω
      (addOmega2Poset_hasKappaCC_of_power hp hΛ) hG hθ hc ?_
    have hmem : aleph2In M.carrier ∈ θ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In (M := M.carrier)) hc.1 with
          hl | he | hg
      · exact hl
      · exact (heq he.symm).elim
      · exact (ZFSet.mem_irrefl _ (h2θ hg)).elim
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn h2) hc.1 with hl | he | hg
    · exact hc.1.isTransitive _ hl
    · rw [he]
    · exact (hc.2 _ hmem (hasInjectionIn_of_mem_cardSuccIn h2 hg)).elim

theorem addOmega2Poset_preserves_cardSuccIn_of_power (M : CTM.{u})
    (hp : PowerOneLeTwoIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier κ =
      cardSuccIn M.carrier κ := by
  let MG := (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).model
  have hκMG : κ ∈ MG := subset_genericExtension (addOmega2Poset M.carrier Λ hΛ) hG.one_mem hκM
  have h2Sub : aleph2In M.carrier ⊆ cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := M.carrier) aleph1In_mem)
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · exact (isOrdinal_cardSuccIn hκM).isTransitive _ hlt
    · change cardSuccIn M.carrier (aleph1In M.carrier) ⊆ cardSuccIn M.carrier κ; rw [heq]
    · exfalso
      have hInj := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hgt
      exact not_hasInjectionIn_cardSuccIn (M := M.carrier) hκM
        (hasInjectionIn_trans (cardSuccIn_mem hκM) aleph1In_mem hκM hInj
          (hasInjectionIn_of_subset aleph1In_mem h1Sub))
  have hSuccCard := addOmega2Poset_preserves_cardinals_of_power M hp hΛ hG (cardSuccIn_mem hκM)
    (isCardinalIn_cardSuccIn hκM) h2Sub
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) hκMG) (isOrdinal_cardSuccIn (M := M.carrier) hκM) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
    exact not_hasInjectionIn_cardSuccIn (M := MG) hκMG
      ⟨f, subset_genericExtension (addOmega2Poset M.carrier Λ hΛ) hG.one_mem hfM, hfI⟩
  · exact heq
  · exfalso
    exact hSuccCard.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) hκMG hgt)

/-- Under 2^ℵ₁ = ℵ₂, Add(ω₂, Λ) preserves `alephNatIn M n` for all `n : ℕ`. -/
theorem addOmega2Poset_preserves_alephNat_of_power (M : CTM.{u})
    (hp : PowerOneLeTwoIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G) (n : ℕ) :
    alephNatIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier n =
      alephNatIn M.carrier n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => exact countablyClosed_aleph1In_eq M _ (addOmega2Poset_countablyClosed hΛ) hG
    | succ m =>
      have : TransitiveModel M.carrier := M.model
      change cardSuccIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier
          (alephNatIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier (m + 1)) =
        cardSuccIn M.carrier (alephNatIn M.carrier (m + 1))
      rw [ih]
      have h1Sub : aleph1In M.carrier ⊆ alephNatIn M.carrier (m + 1) := by
        clear ih
        induction m with
        | zero => exact fun _ h => h
        | succ r ihr =>
          exact fun z hz => (isOrdinal_alephNatIn (M := M.carrier) (r + 2)).isTransitive _
            (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem (M := M.carrier) (r + 1))
              (isOrdinal_alephNatIn (M := M.carrier) (r + 1))) (ihr hz)
      exact addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG
        (alephNatIn_mem (m + 1)) (isCardinalIn_alephNatIn (m + 1)) h1Sub

/-- Under 2^ℵ₁ = ℵ₂, Add(ω₂, Λ) preserves `alephOmegaIn M`. -/
theorem addOmega2Poset_preserves_alephOmega_of_power (M : CTM.{u})
    (hp : PowerOneLeTwoIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G) :
    alephOmegaIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier =
      alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier :=
    (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).model
  ext x; rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by
    rw [addOmega2Poset_preserves_alephNat_of_power M hp hΛ hG n]

theorem addOmega2Poset_preserves_cardinals (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)
    {θ : ZFSet.{u}} (hθ : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ)
    (h2θ : aleph2In M.carrier ⊆ θ) :
    IsCardinalIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier θ :=
  addOmega2Poset_preserves_cardinals_of_power M (powerOneLeTwoIn_of_gch hGCH)
    hΛ hG hθ hc h2θ

theorem addOmega2Poset_preserves_cardSuccIn (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier κ =
      cardSuccIn M.carrier κ :=
  addOmega2Poset_preserves_cardSuccIn_of_power M (powerOneLeTwoIn_of_gch hGCH)
    hΛ hG hκM hκCard h1Sub

theorem addOmega2Poset_preserves_alephNat (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G) (n : ℕ) :
    alephNatIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier n =
      alephNatIn M.carrier n :=
  addOmega2Poset_preserves_alephNat_of_power M (powerOneLeTwoIn_of_gch hGCH)
    hΛ hG n

theorem addOmega2Poset_preserves_alephOmega (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G) :
    alephOmegaIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier =
      alephOmegaIn M.carrier :=
  addOmega2Poset_preserves_alephOmega_of_power M (powerOneLeTwoIn_of_gch hGCH)
    hΛ hG

/-- Raise the power at ℵ₂ while keeping a smaller cardinal closed under ℵ₁ powers.
The predicate W records any further conclusion about this extension. -/
theorem exists_ctm_peak_first_from (M : CTM.{u}) (hCH : CHIn M.carrier)
    (hp : PowerOneLeTwoIn M.carrier) {κ Λ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hΛ : Λ ∈ M.carrier) (hΛcard : IsCardinalIn M.carrier Λ) (hκΛ : κ ∈ Λ)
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
  have hSubδ : alephOmegaIn M.carrier ⊆ δ :=
    hd.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  have h2κ : aleph2In M.carrier ⊆ κ := fun _ h => hSub (alephNatIn_subset_alephOmegaIn 2 h)
  let P := addOmega2Poset M.carrier Λ hΛ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  refine ⟨N, countablyClosed_preserves_chIn M P (addOmega2Poset_countablyClosed hΛ)
    hG hCH, hw G hG, hMN hκ, hMN hΛ,
    addOmega2Poset_preserves_cardinals_of_power M hp hΛ hG hκ hc h2κ,
    addOmega2Poset_preserves_cardinals_of_power M hp hΛ hG hΛ hΛcard
      (fun _ h => hΛcard.1.isTransitive _ hκΛ (h2κ h)), ?_, ?_, ?_,
    addOmega2Poset_adds_kappa_subsets M hΛ hG
      (addOmega2Poset_preserves_alephNat_of_power M hp hΛ hG 2)⟩
  · rw [addOmega2Poset_preserves_alephOmega_of_power M hp hΛ hG]
    exact hSub
  · rw [addOmega2Poset_preserves_alephOmega_of_power M hp hΛ hG,
      addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG hA isCardinalIn_alephOmegaIn
        (alephNatIn_subset_alephOmegaIn 1)]
    exact addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG hδ hd
      (fun _ hx ↦ hSubδ (alephNatIn_subset_alephOmegaIn 1 hx))
  · have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    rw [countablyClosed_aleph1In_eq M P (addOmega2Poset_countablyClosed hΛ) hG]
    have hF := TransitiveModel.funsIn_mem (hMN h1) (hMN hκ)
    refine hasInjectionIn_trans hF (hMN (TransitiveModel.funsIn_mem h1 hκ)) (hMN hκ)
      (hasInjectionIn_of_subset hF ?_) (hpow.in_larger_model hMN)
    intro f hf
    obtain ⟨hfN, hfunc⟩ := (TransitiveModel.mem_funsIn (hMN h1) (hMN hκ)).mp hf
    exact (TransitiveModel.mem_funsIn h1 hκ).mpr
      ⟨closedThrough_no_new_funs M P h1 isOrdinal_aleph1In (omega_subset_alephNatIn 1)
        (addOmega2Poset_closedThrough hΛ) hG hκ hfN hfunc, hfunc⟩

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
    (gchIn_implies_chIn hGCH) (powerOneLeTwoIn_of_gch hGCH) hκ hReg.1 hΛ hΛcard hκΛ
    hSub hpow (fun N ↦ Singular.OldBound N.carrier)
    (fun _ hG ↦ Singular.oldBound_closed M _ (addOmega2Poset_countablyClosed hΛ) hG
      (Singular.oldBound_of_gch hGCH))
  exact ⟨N, hCH, ho, κ, hk, Λ, hl, hck, hcl, hκΛ, hΩ, he, hpinj, hL⟩

assert_standard_axioms exists_ctm_peak_first_from
assert_standard_axioms exists_ctm_peak_first

end TopologyByExample.Forcing
