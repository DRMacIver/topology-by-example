/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpectrumCoverage
public import TopologyByExample.Forcing.Examples.LargePowerSingularBoundCcc
public import TopologyByExample.Forcing.Examples.LargePowerSingularBoundSentence
public import TopologyByExample.Forcing.Examples.LargePowerSingularPeakGap
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Relative model for the exact intermediate count

Assume a countable transitive ground with CH and 2^ℵ₁ = ℵ₂ in which every
uncountable cardinal has countable power at most its second successor,
with equality at ℵ_ω. The upper bound survives the two countably closed
extensions. In the final ccc extension it survives above the new continuum.
The initial supply of countable sequences in ℵ_ω remains a lower bound.
Together these give a relative certificate for the intermediate count.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- In the initial model and both closed extensions, all uncountable
cardinals have countable power bounded by their double successor. -/
def OldDoubleBound (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ)
      (cardSuccIn M (cardSuccIn M κ))

private theorem old_double_subset {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    cardSuccIn M (cardSuccIn M κ) ⊆ cardSuccIn N (cardSuccIn N κ) := by
  have hm := cardSuccIn_mem hκ
  have hn := cardSuccIn_mem (hMN hκ)
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hm)
      (isOrdinal_cardSuccIn hn) with h | he | h
  · exact (isOrdinal_cardSuccIn hn).isTransitive _ h
  · rw [he]
  have hi := (hasInjectionIn_of_mem_cardSuccIn hm h).in_larger_model hMN
  exact (not_hasInjectionIn_cardSuccIn hn (hasInjectionIn_trans (cardSuccIn_mem hn) (hMN hm)
    hn hi (hasInjectionIn_of_subset (hMN hm) (old_successor_subset hMN hκ)))).elim

private theorem old_double_extension {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (ho : OldDoubleBound M) (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M)
    (hc : IsCardinalIn N κ) (hw : ZFSet.omega ∈ κ) :
    HasInjectionIn N (TransitiveModel.funsIn M ZFSet.omega κ) (cardSuccIn N (cardSuccIn N κ)) := by
  have hc' : IsCardinalIn M κ := ⟨hc.1, fun α ha hi ↦ hc.2 α ha (hi.in_larger_model hMN)⟩
  have hd := hMN (cardSuccIn_mem (cardSuccIn_mem hκ))
  exact hasInjectionIn_trans (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ))
    hd (cardSuccIn_mem (cardSuccIn_mem (hMN hκ))) ((ho κ hκ hc' hw).in_larger_model hMN)
    (hasInjectionIn_of_subset hd (old_double_subset hMN hκ))

theorem oldDoubleBound_closed (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (ho : OldDoubleBound M.carrier) :
    OldDoubleBound (M.extend P hG).carrier := by
  intro κ hκ hcard hω
  have hκM := (isOrdinal_mem_genericExtension_iff hG hcard.1).mp hκ
  have hF := TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  refine hasInjectionIn_trans hF (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκM))
    (cardSuccIn_mem (cardSuccIn_mem hκ)) (hasInjectionIn_of_subset hF ?_)
    (old_double_extension ho hMN hκM hcard hω)
  intro f hf
  exact (TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκM).mpr
    ⟨countablyClosed_no_new_funs_omega M P hc hG hκM _ hf,
      ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκ).mp hf).2⟩

theorem doubleBound_ccc (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : OldDoubleBound M.carrier) : IterBound (M.extend P hG).carrier 2 := by
  intro κ hκ hk hω hR _
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hκM := (isOrdinal_mem_genericExtension_iff hG hk.1).mp hκ
  have hs := cardSuccIn_mem hκ
  have hd := cardSuccIn_mem hs
  have hc' := isCardinalIn_cardSuccIn hs
  have h₁ := (isOrdinal_cardSuccIn hκ).isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hk.1)
  have h₂ := hc'.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hs (isOrdinal_cardSuccIn hκ))
  exact ccc_count_sequences M P hc hG hκM hd hc'
    (fun _ hz ↦ h₂ (h₁ (hk.1.isTransitive _ hω hz)))
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hκ hd
      hR (hasInjectionIn_of_subset hκ fun _ hx ↦ h₂ (h₁ hx)))
    (old_double_extension ho hMN hκM hk hω)

assert_standard_axioms oldDoubleBound_closed
assert_standard_axioms doubleBound_ccc

end TopologyByExample.Forcing.Singular

namespace TopologyByExample.Cardinals.Coverage

open Cardinal TopologyByExample.Forcing TopologyByExample.Forcing.Singular
open scoped Ordinal

/-- From an initial model with the specified countable powers, jointly
obtain the hypotheses for exactly 2850 profiles. -/
def oneStepConsistentWithZFC
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ PowerOneLeTwoIn M.carrier ∧
      CountablePowerIn M.carrier 2 ∧ OldDoubleBound M.carrier) :
    ConsistentWithZFC (SpectrumHyp ∧ Order.succ (aleph.{0} ω) < aleph ω ^ ℵ₀ ∧
      ∀ κ : Cardinal.{0}, 𝔠 < κ → κ ^ ℵ₀ ≤ Order.succ (Order.succ κ)) where
  sentence := singularFamilyPeakConsistentWithZFC.sentence.and
    ((countablePowerSentence 2).and (iterBoundSentence 2))
  isSentence := rfl
  faithful := and_congr singularFamilyPeakConsistentWithZFC.faithful
    (and_congr (satisfies_countablePowerSentence_univ_iff 1)
      (satisfies_iterBoundSentence_univ_iff 2))
  model := by
    obtain ⟨M, hch, hp, hlo, hup⟩ := h
    obtain ⟨N, hc, h₂, hlt, hf, hl, hu⟩ := exists_ctm_singular_peak_gap_with 4 2 M hch hp hlo
      (fun N ↦ OldDoubleBound N.carrier) (fun E ↦ Satisfies E (iterBoundSentence 2)) hup
      oldDoubleBound_closed (fun A P hcc _ hG ho ↦ (satisfies_iterBoundSentence_iff 2).mpr
        (doubleBound_ccc A P hcc hG ho))
    exact ⟨N, ⟨hc, h₂, hlt, hf⟩, hl, hu⟩

assert_standard_axioms oneStepConsistentWithZFC

end TopologyByExample.Cardinals.Coverage
