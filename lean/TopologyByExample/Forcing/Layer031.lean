/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.PFAModel
public import TopologyByExample.Forcing.Layer004
public import TopologyByExample.Forcing.Layer025
public import TopologyByExample.Forcing.Layer030

/-!
# `TopologyByExample.Forcing.Layer031`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakFirst
section _Consolidated_001

/-!
# A large power at ℵ₂ with no new functions on ℵ₁

Start with the constructible model, put κ = ℵ_(ω+2) and Λ = κ⁺,
and add Λ many subsets of ω₂. Distributivity preserves κ^ℵ₁ = κ
as well as the first two uncountable cardinals. The chain condition
preserves the higher cardinals and needs only 2^ℵ₁ = ℵ₂.
The arguments for preservation of
successors and small alephs adapt those in `CountablyClosedAndCardinals`,
written by Gemini under the same direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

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

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularRecords
section _Consolidated_002

/-!
# Coding labelled finite tuples by countable conditions

Use five tags for the two bit assignments, the tuple graph, the
equality pattern and the bits of the branches in the tuple. On any
overlap compatible codes agree on all these relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFSet (pair prod omega)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The ambient set of indices for the controls. -/
def labels (B : ZFSet.{u}) : ZFSet.{u} := prod omega (prod B B)

/-- The level-zero location for one control bit. -/
def loc (t i j : ZFSet.{u}) : ZFSet.{u} := pair (pair t (pair i j)) ∅

/-- Five binary relations on the shared support of each record. -/
def fact (A x p q t i j : ZFSet.{u}) : Prop :=
  (t = zfNat 0 ∧ pair (pair i j) (zfNat 1) ∈ p) ∨
  (t = zfNat 1 ∧ pair (pair i j) (zfNat 1) ∈ q) ∨
  (t = zfNat 2 ∧ pair i j ∈ x) ∨
  (t = zfNat 3 ∧ ∃ a ∈ A, pair i a ∈ x ∧ pair j a ∈ x) ∨
  (t = zfNat 4 ∧ ∃ a ∈ A, pair i a ∈ x ∧ pair (pair a j) (zfNat 1) ∈ p)

/-- A condition containing a complete record over a support W. -/
def Records (A W x p q d : ZFSet.{u}) : Prop :=
  x ⊆ prod W W ∧ dom p ⊆ prod W W ∧ dom q ⊆ prod W W ∧
  ∀ t ∈ omega, ∀ i ∈ W, ∀ j ∈ W, ∃ b ∈ zfNat 2,
    pair (loc t i j) b ∈ d ∧ (b = zfNat 1 ↔ fact A x p q t i j)

private theorem nat_mem (n : ℕ) : zfNat.{u} n ∈ M :=
  TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)

private theorem bit_def (p i j : ℕ) :
    DefinablePred M (fun ρ ↦ pair (pair (ρ i) (ρ j)) (zfNat 1) ∈ ρ p) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h : DefinablePred M (fun ρ ↦ ∃ z ∈ M,
      z = pair (ρ i) (ρ j) ∧ pair z (zfNat 1) ∈ ρ p) :=
    DefinablePred.ex ((Delta0Pred.isPair ht he (i+1) (j+1) 0).toDefinable.and
      ((Delta0Pred.pair_mem ht he 1 0 (p+2)).spec (nat_mem 1)).toDefinable)
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, TransitiveModel.pair_mem (hρ i) (hρ j), rfl, h⟩⟩

theorem fact_def {A : ZFSet.{u}} (ha : A ∈ M) (x p q t i j : ℕ) :
    DefinablePred M (fun ρ ↦ fact A (ρ x) (ρ p) (ρ q) (ρ t) (ρ i) (ρ j)) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have tag := fun n ↦ DefinablePred.eq_const (M := M) (nat_mem n) t
  exact ((tag 0).and (bit_def p i j)).or
    (((tag 1).and (bit_def q i j)).or
      (((tag 2).and (Delta0Pred.pair_mem ht he i j x).toDefinable).or
        (((tag 3).and (DefinablePred.bex_const ht ha
          ((Delta0Pred.pair_mem ht he (i+1) 0 (x+1)).toDefinable.and
            (Delta0Pred.pair_mem ht he (j+1) 0 (x+1)).toDefinable))).or
        ((tag 4).and (DefinablePred.bex_const ht ha
          ((Delta0Pred.pair_mem ht he (i+1) 0 (x+1)).toDefinable.and
            (bit_def (p+1) 0 (j+1))))))))

theorem loc_mem {t i j : ZFSet.{u}} (ht : t ∈ M) (hi : i ∈ M) (hj : j ∈ M) :
    loc t i j ∈ M :=
  TransitiveModel.pair_mem (TransitiveModel.pair_mem ht (TransitiveModel.pair_mem hi hj))
    (TransitiveModel.empty_mem M)

theorem loc_def (z t i j : ℕ) :
    DefinablePred M (fun ρ ↦ ρ z = loc (ρ t) (ρ i) (ρ j)) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h : DefinablePred M (fun ρ ↦ ∃ a ∈ M, a = pair (ρ i) (ρ j) ∧
      ∃ b ∈ M, b = pair (ρ t) a ∧ ρ z = pair b ∅) :=
    DefinablePred.ex ((Delta0Pred.isPair ht he (i+1) (j+1) 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isPair ht he (t+2) 1 0).toDefinable.and
        ((Delta0Pred.isPair ht he 1 0 (z+3)).spec (TransitiveModel.empty_mem M)).toDefinable)))
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩
    exact h
  · intro h
    have ha := TransitiveModel.pair_mem (hρ i) (hρ j)
    exact ⟨_, ha, rfl, _, TransitiveModel.pair_mem (hρ t) ha, rfl, h⟩

private theorem recorded_def (d t i j b : ℕ) :
    DefinablePred M (fun ρ ↦ pair (loc (ρ t) (ρ i) (ρ j)) (ρ b) ∈ ρ d) := by
  have h : DefinablePred M (fun ρ ↦ ∃ z ∈ M, z = loc (ρ t) (ρ i) (ρ j) ∧
      pair z (ρ b) ∈ ρ d) :=
    DefinablePred.ex ((loc_def 0 (t+1) (i+1) (j+1)).and
      (Delta0Pred.pair_mem TransitiveModel.trans TransitiveModel.nonempty 0 (b+1)
        (d+1)).toDefinable)
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, loc_mem (hρ t) (hρ i) (hρ j), rfl, h⟩⟩

private theorem support_def (x w : ℕ) :
    DefinablePred M (fun ρ ↦ ρ x ⊆ prod (ρ w) (ρ w)) := by
  have ht := TransitiveModel.trans (M := M)
  exact (DefinablePred.ball ht x (DefinablePred.bex ht (w+1)
    (DefinablePred.bex ht (w+2)
      (Delta0Pred.isPair ht TransitiveModel.nonempty 1 0 2).toDefinable))).of_iff
      fun _ _ ↦ ⟨fun h _ hz ↦ ZFSet.mem_prod.mpr (h _ hz),
        fun h _ hz ↦ ZFSet.mem_prod.mp (h hz)⟩

private theorem dom_support_def (p w : ℕ) :
    DefinablePred M (fun ρ ↦ dom (ρ p) ⊆ prod (ρ w) (ρ w)) := by
  have h : DefinablePred M (fun ρ ↦ ∃ a ∈ M, a = dom (ρ p) ∧ a ⊆ prod (ρ w) (ρ w)) :=
    DefinablePred.ex ((Delta0Pred.isDom TransitiveModel.trans TransitiveModel.nonempty
      (p+1) 0).toDefinable.and (support_def 0 (w+1)))
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨_, _, he, hb⟩ ↦ he ▸ hb,
    fun h ↦ ⟨_, dom_mem (hρ p), rfl, h⟩⟩

theorem records_def {A : ZFSet.{u}} (ha : A ∈ M) (w x p q d : ℕ) :
    DefinablePred M (fun ρ ↦ Records A (ρ w) (ρ x) (ρ p) (ρ q) (ρ d)) := by
  have ht := TransitiveModel.trans (M := M)
  exact (support_def x w).and ((dom_support_def p w).and ((dom_support_def q w).and
    (DefinablePred.ball_const ht TransitiveModel.omega_mem (DefinablePred.ball ht (w+1)
      (DefinablePred.ball ht (w+2) (DefinablePred.bex_const ht (nat_mem 2)
        ((recorded_def (d+4) 3 2 1 0).and ((DefinablePred.eq_const (nat_mem 1) 0).iff
          (fact_def ha (x+4) (p+4) (q+4) 3 2 1)))))))))

end TopologyByExample.Forcing.Singular

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularSplit
section _Consolidated_003

/-!
# A common extension splitting all changed coordinates

First take the union of the two old conditions. Choose a level δ admitting
the desired threshold and strictly above every level used in that union.
The new condition covers the old domain and every tuple vertex through
level δ. Below δ it copies prescribed bits between corresponding vertices.
At δ it gives different bits to every changed pair. The generic branches
therefore match at the required threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A C N n x y p q s δ : ZFSet.{u}}

private theorem union_mem (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (addOmega1Poset M A ha).P)
    (h : Agree p q) : p ∪ q ∈ (addOmega1Poset M A ha).P := by
  obtain ⟨r, hr, hp', hq'⟩ := addOmega1Poset_union_compat ha hp hq h
  have hs : p ∪ q ⊆ r := fun _ hu ↦ (ZFSet.mem_union.mp hu).elim
    (fun h ↦ ((addOmega1Poset_le_iff ha).mp hp').2.2 h)
    (fun h ↦ ((addOmega1Poset_le_iff ha).mp hq').2.2 h)
  obtain ⟨hrm, hrsub, hrf, hrc⟩ := (mem_addOmega1Poset_P ha).mp hr
  have hm := TransitiveModel.union_mem ((mem_addOmega1Poset_P ha).mp hp).1
    ((mem_addOmega1Poset_P ha).mp hq).1
  refine (mem_addOmega1Poset_P ha).mpr
    ⟨hm, fun _ h ↦ hrsub (hs h), ⟨fun _ h ↦ hrf.1 _ (hs h),
      fun _ _ _ h h' ↦ hrf.2 _ _ _ (hs h) (hs h')⟩,
      isCountableIn_of_subset (dom_mem hm) (dom_mem hrm) ?_ hrc⟩
  intro z hz
  obtain ⟨b, hb⟩ := mem_dom.mp hz
  exact mem_dom.mpr ⟨b, hs hb⟩

private theorem fresh (ha : A ∈ M) (hs : s ∈ (addOmega1Poset M A ha).P)
    (hcof : ∀ β ∈ aleph1In M, ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C) :
    ∃ δ ∈ aleph1In M, δ ∉ ran (dom s) ∧ ZFSet.pair δ N ∈ C := by
  obtain ⟨hm, hsub, _, hc⟩ := (mem_addOmega1Poset_P ha).mp hs
  have hd : dom s ⊆ ZFSet.prod A (aleph1In M) := by
    intro z hz
    obtain ⟨b, hb⟩ := mem_dom.mp hz
    exact (ZFSet.pair_mem_prod.mp (hsub hb)).1
  have hr : ran (dom s) ⊆ aleph1In M := by
    intro γ hγ
    obtain ⟨a, ha⟩ := mem_ran.mp hγ
    exact (ZFSet.pair_mem_prod.mp (hd ha)).2
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 (ran_mem (dom_mem hm)) hr
    (isCountableIn_fields (dom_mem hm) hd hc).2
  obtain ⟨δ, hδ, hlt, hh⟩ := hcof β hβ
  exact ⟨δ, hδ, fun he ↦ ZFSet.mem_irrefl δ
    ((isOrdinal_aleph1In.mem hδ).isTransitive.mem_trans (hb _ he) hlt), hh⟩

private theorem range_sub (hf : ZFSet.IsFunc n A x) : ran x ⊆ A := by
  intro a ha
  obtain ⟨i, hi⟩ := mem_ran.mp ha
  exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2

private theorem assign (ha : A ∈ M) (hn : n ∈ ZFSet.omega)
    (hx : x ∈ TransitiveModel.funsIn M n A) (hy : y ∈ TransitiveModel.funsIn M n A)
    (hs : s ∈ (addOmega1Poset M A ha).P) (h : AgreesOnSlots n x y s)
    (hδ : δ ∈ aleph1In M) (hd : δ ∉ ran (dom s)) :
    let D := addOmega1Poset M A ha
    ∃ r ∈ D.P, s ⊆ r ∧ ∀ G : Set ZFSet.{u}, IsGeneric D G → r ∈ G →
      ∀ a ∈ ran x ∪ ran y, ∀ γ ∈ insert δ δ,
        ZFSet.pair a γ ∈ val G (bitsName D (ZFSet.prod A (aleph1In M))) ↔
        MarkBit n x y s δ (ZFSet.pair a γ) := by
  have ht := TransitiveModel.trans (M := M)
  have hm := ht TransitiveModel.omega_mem hn
  obtain ⟨hxm, fx⟩ := (TransitiveModel.mem_funsIn hm ha).mp hx
  obtain ⟨hym, fy⟩ := (TransitiveModel.mem_funsIn hm ha).mp hy
  obtain ⟨hsm, hsub, hf, hc⟩ := (mem_addOmega1Poset_P ha).mp hs
  have hv := TransitiveModel.union_mem (ran_mem hxm) (ran_mem hym)
  have hdm := ht aleph1In_mem hδ
  have hdm' := TransitiveModel.insert_mem hdm hdm
  let T := dom s ∪ ZFSet.prod (ran x ∪ ran y) (insert δ δ)
  have htm : T ∈ M := TransitiveModel.union_mem (dom_mem hsm)
    (TransitiveModel.prod_mem hv hdm')
  have htc : IsCountableIn M T := isCountableIn_union (dom_mem hsm)
    (TransitiveModel.prod_mem hv hdm') hc (isCountableIn_prod hv hdm'
      (isCountableIn_union (ran_mem hxm) (ran_mem hym)
        (isCountableIn_ran_of_tuple hn ha hx) (isCountableIn_ran_of_tuple hn ha hy))
      (isCountableIn_insert hdm hdm (isCountableIn_of_mem_aleph1In hδ)))
  have hts : T ⊆ ZFSet.prod A (aleph1In M) := by
    intro z hz
    rcases ZFSet.mem_union.mp hz with hz | hz
    · obtain ⟨b, hb⟩ := mem_dom.mp hz
      exact (ZFSet.pair_mem_prod.mp (hsub hb)).1
    obtain ⟨a, hA, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp hz
    refine ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.mem_union.mp hA).elim (fun h ↦ range_sub fx h) (fun h ↦ range_sub fy h), ?_⟩
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | hγ
    · exact hδ
    exact isOrdinal_aleph1In.isTransitive.mem_trans hγ hδ
  obtain ⟨r, hr, hdr, hbit⟩ := exists_bits ha htm hts htc
    (definable_markBit hm hxm hym hsm hdm fx fy)
  refine ⟨r, hr, ?_, fun G hg hrg a hA γ hγ ↦ ?_⟩
  · intro z hz
    obtain ⟨u, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    have hu : u ∈ T := ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨b, hz⟩))
    exact (hbit u hu b hb).mpr (markBit_preserves hf h hd hz)
  have hz : ZFSet.pair a γ ∈ T := ZFSet.mem_union.mpr
    (Or.inr (ZFSet.pair_mem_prod.mpr ⟨hA, hγ⟩))
  obtain ⟨b, hb⟩ := mem_dom.mp (hdr.symm ▸ hz : ZFSet.pair a γ ∈ dom r)
  have hb' := (ZFSet.pair_mem_prod.mp (((mem_addOmega1Poset_P ha).mp hr).2.1 hb)).2
  exact (mem_bitsName_iff hg hrg hb).trans ((hbit _ hz b hb').mp hb)

/-- A common extension producing simultaneous high splits in all differing slots. -/
theorem split_aligned (ha : A ∈ M)
    (hcof : ∀ β ∈ aleph1In M, ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C)
    (hn : n ∈ ZFSet.omega) (hx : x ∈ TransitiveModel.funsIn M n A)
    (hy : y ∈ TransitiveModel.funsIn M n A)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hq : q ∈ (addOmega1Poset M A ha).P)
    (h : Aligned n x y p q) :
    let D := addOmega1Poset M A ha
    ∃ r ∈ D.P, D.Le r p ∧ D.Le r q ∧ ∀ G : Set ZFSet.{u}, IsGeneric D G → r ∈ G →
      Match (aleph1In M) (val G (bitsName D (ZFSet.prod A (aleph1In M)))) C N n x y := by
  have hs := union_mem ha hp hq h.agree
  obtain ⟨δ, hδ, hd, hh⟩ := fresh ha hs hcof
  have hf := ((mem_addOmega1Poset_P ha).mp hs).2.2.1
  obtain ⟨r, hr, hsr, hbit⟩ := assign ha hn hx hy hs (h.agreesOnSlots hf) hδ hd
  refine ⟨r, hr, (addOmega1Poset_le_iff ha).mpr
    ⟨hr, hp, fun _ h ↦ hsr (ZFSet.mem_union.mpr (Or.inl h))⟩,
    (addOmega1Poset_le_iff ha).mpr ⟨hr, hq, fun _ h ↦ hsr (ZFSet.mem_union.mpr (Or.inr h))⟩,
    fun G hg hrg i hi γ hγ he hn' ↦ ?_⟩
  have hne : apply x i ≠ apply y i := fun he ↦ hn' (he ▸ Iff.rfl)
  have hm := TransitiveModel.trans (M := M) TransitiveModel.omega_mem hn
  have fx := ((TransitiveModel.mem_funsIn hm ha).mp hx).2
  have fy := ((TransitiveModel.mem_funsIn hm ha).mp hy).2
  have hb := hbit G hg hrg
  have h₁ := hb _ (ZFSet.mem_union.mpr (Or.inl (tuple_mem_ran fx hi)))
  have h₂ := hb _ (ZFSet.mem_union.mpr (Or.inr (tuple_mem_ran fy hi)))
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ)
      (isOrdinal_aleph1In.mem hδ) with hlt | rfl | hgt
  · have hγ' : γ ∈ insert δ δ := ZFSet.mem_insert_of_mem _ hlt
    exact (hn' ((h₁ γ hγ').trans
      ((h.markBit_below fx fy hi hne hlt).trans (h₂ γ hγ').symm))).elim
  · exact hh
  · have hδ' : δ ∈ insert δ δ := ZFSet.mem_insert _ _
    exact (h.markBit_split fy hi hne hd ((h₁ δ hδ').symm.trans
      ((he δ hgt).trans (h₂ δ hδ')))).elim

assert_standard_axioms split_aligned

end TopologyByExample.Forcing.Singular

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Generic
section _Consolidated_004

/-!
# The generic closure-free square sequence

The union of a generic filter on `sqPoset M` is a closure-free square sequence on `ω₂^M`, and
`ω₂^M` is still `ω₂` in the extension. Hence the generic extension of a countable transitive model
satisfies `SquareOmegaOneIn`, and there is a countable transitive model of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Generic

theorem sqClause_mono {M M' : Set ZFSet.{u}} (hS : M ⊆ M') {C β : ZFSet.{u}}
    (h : SqClause M C β) : SqClause M' C β := by
  refine ⟨h.1, h.2.1, fun c hc => ?_, h.2.2.2⟩
  obtain ⟨f, hfM, hf⟩ := h.2.2.1 c hc
  exact ⟨f, hS hfM, hf⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of conditions whose top is at least `β` is in `M`. -/
theorem sqDense_set_mem {β : ZFSet.{u}} (hβ : β ∈ M) :
    ZFSet.sep (fun q => ∀ z ∈ M, TopRel M q z → β ⊆ z) (sqCondSet M) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hD : Definable1 M (fun q => ∀ z ∈ M, TopRel M q z → β ⊆ z) :=
    (DefinablePred.all ((definablePred_topRel 1 0).imp
      ((Delta0Pred.subset hT hNe 0 1).spec hβ).toDefinable)).of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hD sqCondSet_mem

/-- The generic extension satisfies the closure-free square principle. -/
theorem squareOmegaOneIn_extend (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    SquareOmegaOneIn (M.extend (sqPoset M.carrier) hG).carrier := by
  let poset := sqPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have h2eq := sqPoset_aleph2In_eq M hG
  have hGc : ∀ p ∈ G, IsSqCond M.carrier p := fun p hp =>
    (mem_sqCondSet_iff.mp (hG.subset hp)).2
  let C := ZFSet.sUnion (genericSet poset G)
  have hCMG : C ∈ MG := TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset
    hG.toIsFilter)
  have hmemC : ∀ z, z ∈ C ↔ ∃ p ∈ G, z ∈ p := fun z => by
    rw [ZFSet.mem_sUnion]
    exact ⟨fun ⟨p, hp, hz⟩ => ⟨p, (mem_genericSet hG.subset).mp hp, hz⟩,
      fun ⟨p, hp, hz⟩ => ⟨p, (mem_genericSet hG.subset).mpr hp, hz⟩⟩
  have hsubC : ∀ p ∈ G, p ⊆ C := fun p hp z hz => (hmemC z).mpr ⟨p, hp, hz⟩
  -- `C` is a function
  have hCfun : IsFunction C := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
    · obtain ⟨p, hp, hz⟩ := (hmemC z).mp hz
      exact (hGc p hp).1.1 z hz
    · obtain ⟨p, hp, h₁⟩ := (hmemC _).mp h₁
      obtain ⟨q, hq, h₂⟩ := (hmemC _).mp h₂
      obtain ⟨r, hrP, hrp, hrq⟩ := hG.toIsFilter.compat hp hq
      have hr : IsSqCond M.carrier r := (mem_sqCondSet_iff.mp hrP).2
      rcases (hGc p hp).subset_or_subset (hGc q hq)
        (subset_of_sqPoset_le hrp) (subset_of_sqPoset_le hrq) hr.1 with h | h
      · exact (hGc q hq).1.2 a b₁ b₂ (h h₁) h₂
      · exact (hGc p hp).1.2 a b₁ b₂ h₁ (h h₂)
  -- every `β ∈ ω₂` lies in the domain of some condition of `G`
  have hexq : ∀ β ∈ aleph2In M.carrier, ∃ q ∈ G, β ∈ dom q := by
    intro β hβ
    have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ
    have hDM := sqDense_set_mem hβM
    have hdense : poset.IsDense (ZFSet.sep (fun q => ∀ z ∈ M.carrier, TopRel M.carrier q z →
        β ⊆ z) (sqCondSet M.carrier)) := by
      intro s hs
      obtain ⟨q, hq, hsq, hβq⟩ := sqPoset_dense_top β hβ s hs
      have hqc := mem_sqCondSet_iff.mp hq
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hq, fun z _ hz => ?_⟩, sqPoset_le_of_subset hq hs hsq⟩
      rw [(topRel_iff hqc.2).mp hz]
      exact hβq
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDM hdense
    obtain ⟨hqP, hqt⟩ := ZFSet.mem_sep.mp hqD
    have hqc := mem_sqCondSet_iff.mp hqP
    refine ⟨q, hqG, ?_⟩
    rw [hqc.2.dom_eq]
    exact ord_mem_zfSucc_of_subset ((isOrdinal_aleph2In (M := M.carrier)).mem hβ)
      hqc.2.isOrdinal_top (hqt _ (TransitiveModel.trans aleph2In_mem hqc.2.top_mem)
        ((topRel_iff hqc.2).mpr rfl))
  have hdomC : ∀ β ∈ aleph2In M.carrier, β ∈ dom C := by
    intro β hβ
    obtain ⟨q, hqG, hβq⟩ := hexq β hβ
    obtain ⟨b, hb⟩ := mem_dom.mp hβq
    exact mem_dom.mpr ⟨b, hsubC q hqG hb⟩
  have hCsub : ∀ z ∈ C, ∃ a b, z = ZFSet.pair a b ∧ a ∈ aleph2In M.carrier ∧
      b ∈ TransitiveModel.powersetIn M.carrier (aleph2In M.carrier) := by
    intro z hz
    obtain ⟨p, hp, hzp⟩ := (hmemC z).mp hz
    have hpP := hG.subset hp
    have := (mem_sqCondSet_iff.mp hpP).2.subset_prod (mem_sqCondSet_iff.mp hpP).1 hzp
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp this
    exact ⟨a, b, rfl, ha, hb⟩
  have hCfunc : ZFSet.IsFunc (aleph2In MG) (TransitiveModel.powersetIn MG (aleph2In MG)) C := by
    rw [h2eq]
    refine ⟨fun z hz => ?_, fun a ha => ?_⟩
    · obtain ⟨a, b, rfl, ha, hb⟩ := hCsub z hz
      refine ZFSet.pair_mem_prod.mpr ⟨ha, ?_⟩
      obtain ⟨hbM, hbsub⟩ := (TransitiveModel.mem_powersetIn aleph2In_mem).mp hb
      exact (TransitiveModel.mem_powersetIn (hSub aleph2In_mem)).mpr ⟨hSub hbM, hbsub⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp (hdomC a ha)
      exact ⟨b, hb, fun b' hb' => hCfun.2 a b' b hb' hb⟩
  -- the clauses
  refine ⟨C, hCMG, hCfunc, fun β hβ => ?_⟩
  rw [h2eq] at hβ
  obtain ⟨q, hqG, hβq⟩ := hexq β hβ
  have hqc := hGc q hqG
  have hqC : q ⊆ C := hsubC q hqG
  refine (sqClause_congr (fun μ hμ => ?_)).mp (sqClause_mono hSub (hqc.2.2 β hβq))
  exact (apply_eq_of_subset hqc.1 hCfun hqC (hqc.zfSucc_subset_dom hβq hμ)).symm

/-- There is a countable transitive model of the closure-free square principle. -/
theorem exists_ctm_squareOmegaOne : ∃ M : CTM.{0}, SquareOmegaOneIn M.carrier := by
  obtain ⟨M⟩ := exists_ctm.{0}
  have : TransitiveModel M.carrier := M.model
  obtain ⟨G, hG, _⟩ := exists_generic M (sqPoset M.carrier) (sqPoset M.carrier).one_mem_P
  exact ⟨M.extend (sqPoset M.carrier) hG, squareOmegaOneIn_extend M hG⟩

end Generic

end TopologyByExample.Forcing

end
end _Consolidated_004
