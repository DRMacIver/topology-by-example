/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Layer029
public import TopologyByExample.Forcing.Layer036
public import TopologyByExample.Forcing.Layer038

/-!
# `TopologyByExample.Forcing.Layer039`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularExact
section _Consolidated_001

/-!
# The countable power bound holds in the same model as the splitting family

The first two forcings add no countable sequences of ordinals. In the last
extension, each sequence of ordinals is contained in a countable set in the
previous model. This gives the countable power bound above the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal
open TopologyByExample.Cardinals ZFFormula

/-- Joint model certificate for the positive hypotheses of the 2822 profiles
and the arithmetic obstruction to every remaining profile. -/
def exactSpectrumConsistentWithZFC :
    ConsistentWithZFC (((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧
      Nonempty (SingularTests.Family (Cardinal.aleph ω))) ∧ CountablePowerBound.{0}) where
  sentence := singularFamilyPeakConsistentWithZFC.sentence.and boundSentence
  isSentence := rfl
  faithful := and_congr singularFamilyPeakConsistentWithZFC.faithful
    satisfies_boundSentence_univ_iff
  model := by
    obtain ⟨N, hc, hp, hlt, hf, hb⟩ := exists_ctm_large_power_peak_with.{0} 4 (AfterCohen 7)
      (fun E ↦ Satisfies E familySentence ∧ Satisfies E boundSentence)
      (afterCohen_of_generic 7) (fun M h ho G hG ↦ ⟨h G hG,
        satisfies_boundSentence_iff.mpr
          (bound_ccc M _ (cohenPoset_hasCCC (alephNatIn_mem 7)) hG ho)⟩)
    exact ⟨N, ⟨hc, hp, hlt, hf⟩, hb⟩

assert_standard_axioms exactSpectrumConsistentWithZFC

end TopologyByExample.Forcing.Singular

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularPeakGap
section _Consolidated_002

/-!
# Simultaneous relative consistency with a high countable power

Assume an initial countable transitive model with CH, 2^ℵ₁ = ℵ₂ and
a prescribed supply of countable sequences in ℵ_ω. Take δ = ℵ_(ω+1),
κ = 2^δ and Λ = κ⁺ in this model. The choice of κ ensures that it absorbs
the ℵ₁ power and is at least ℵ_(ω+2).

Add Λ subsets of ω₂, then κ subsets of ω₁, then ℵ₇ Cohen reals. The final
model has the splitting family, 𝔠 = ℵ₇ and ℵ_(ω+2) ≤ 2^ℵ₁ < 2^𝔠.
The old sequences still give the original lower bound for (ℵ_ω)^ℵ₀.
The initial model is a hypothesis throughout this argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal
open TopologyByExample.Cardinals ZFFormula

private theorem reverse_cardIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {A : ZFSet.{u}} (hA : A ∈ M) : HasInjectionIn M (cardIn M A) A := by
  refine hasInjectionIn_of_not_exists_lt_card (cardIn_mem hA) (isCardinalIn_cardIn hA) hA ?_
  exact fun h ↦ ZFSet.mem_irrefl _
    ((cardIn_mem_iff hA (cardIn_mem hA) (isOrdinal_cardIn hA)).mpr h)

private theorem initial_bounds (M : CTM.{u}) :
    ∃ κ ∈ M.carrier, IsCardinalIn M.carrier κ ∧ alephOmegaIn M.carrier ⊆ κ ∧
      cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)) ⊆ κ ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ := by
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let δ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hδ : δ ∈ M.carrier := cardSuccIn_mem hA
  have hd := isCardinalIn_cardSuccIn hA
  have hAδ : alephOmegaIn M.carrier ⊆ δ :=
    hd.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  let κ := cardIn M.carrier (TransitiveModel.powersetIn M.carrier δ)
  have hP := TransitiveModel.powersetIn_mem hδ
  have hκ : κ ∈ M.carrier := cardIn_mem hP
  have hc := isCardinalIn_cardIn hP
  have hi := hasInjectionIn_trans (cardSuccIn_mem hδ) hP hκ
    (hasInjectionIn_cardSuccIn_powersetIn hδ) (hasInjectionIn_cardIn hP)
  have hδκ : cardSuccIn M.carrier δ ⊆ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hδ) hc.1 with h | he | h
    · exact hc.1.isTransitive _ h
    · rw [he]
    exact ((isCardinalIn_cardSuccIn hδ).2 _ h hi).elim
  exact ⟨κ, hκ, hc, fun _ hx ↦ hδκ ((isOrdinal_cardSuccIn hδ).isTransitive _
    (mem_cardSuccIn_of_isOrdinal hδ hd.1) (hAδ hx)), hδκ,
    powerSet_absorbs_aleph1 hδ hd (fun _ h ↦ hAδ (alephNatIn_subset_alephOmegaIn 1 h))
      hκ (reverse_cardIn hP) (hasInjectionIn_cardIn hP)⟩

/-- Raise both higher powers and the continuum while retaining the old
lower bound on the number of countable sequences in ℵ_ω. The predicate
U can carry a further assumption through both countably closed steps,
with V its consequence in the last ccc extension. -/
theorem exists_ctm_singular_peak_gap_with (k n : ℕ) (M : CTM.{u})
    (hCH : CHIn M.carrier) (hp : PowerOneLeTwoIn M.carrier) (hs : CountablePowerIn M.carrier n)
    (U : CTM.{u} → Prop) (V : Set ZFSet.{u} → Prop) (hU : U M)
    (hclosed : ∀ (A : CTM.{u}) (P : ForcingPoset A.carrier), IsCountablyClosedIn A.carrier P →
      ∀ {G : Set ZFSet.{u}}, ∀ hG : IsGeneric P G, U A → U (A.extend P hG))
    (hfinal : ∀ (A : CTM.{u}) (P : ForcingPoset A.carrier), HasCCC A.carrier P →
      ∀ {G : Set ZFSet.{u}}, ∀ hG : IsGeneric P G, U A → V (A.extend P hG).carrier) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (k + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧
      Satisfies N.carrier familySentence ∧ Satisfies N.carrier (countablePowerSentence n) ∧
      V N.carrier := by
  obtain ⟨κ, hκ, hc, hΩ, hi, hpow⟩ := initial_bounds M
  let Λ := cardSuccIn M.carrier κ
  have hΛ : Λ ∈ M.carrier := cardSuccIn_mem hκ
  have hκΛ : κ ∈ Λ := mem_cardSuccIn_of_isOrdinal hκ hc.1
  obtain ⟨N, hch, ⟨hsN, hUN⟩, hk, hl, hck, hcl, hΩN, he, hpN, hL⟩ :=
    exists_ctm_peak_first_from M hCH hp hκ hc hΛ (isCardinalIn_cardSuccIn hκ) hκΛ hΩ hpow
      (fun N ↦ CountablePowerIn N.carrier n ∧ U N) (fun _ hG ↦ ⟨hs.preserve
        (subset_genericExtension _ hG.one_mem)
        (addOmega2Poset_preserves_alephOmega_of_power M hp hΛ hG)
        (addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG),
        hclosed M _ (addOmega2Poset_countablyClosed hΛ) hG hU⟩)
  have hiN : HasInjectionIn N.carrier
      (cardSuccIn N.carrier (cardSuccIn N.carrier (alephOmegaIn N.carrier))) κ := by
    refine hasInjectionIn_of_subset (cardSuccIn_mem (cardSuccIn_mem alephOmegaIn_mem)) ?_
    rw [he]
    exact hi
  let P := addOmega1Poset N.carrier κ hk
  have hcc : HasAleph2CC N.carrier P := addOmega1Poset_aleph2_cc_of_ch hch hk
  have hclo := addOmega1Poset_isCountablyClosed hk
  obtain ⟨L, ⟨hw, hsL, hUL⟩, hchL, _, c, hcm, d, hdm, hccard, hdcard, hcd, ha, hlow, hu, hdl⟩ :=
    exists_ctm_peak_second_from N hch hk hl hck hcl hκΛ hΩN hiN hpN hL
      (fun L ↦ AfterCohen (k + 3) L ∧ CountablePowerIn L.carrier n ∧ U L)
      (fun G hG ↦ ⟨afterCohen_of_generic (k + 3) N hch κ hk hΩN G hG,
        hsN.preserve (subset_genericExtension P hG.one_mem)
          (aleph2CC_and_countablyClosed_preserves_alephOmega N P hclo hcc hG)
          (aleph2CC_and_countablyClosed_preserves_cardSuccIn N P hclo hcc hG),
        hclosed N _ hclo hG hUN⟩)
  refine exists_ctm_peak_final_from k L hchL hcm hdm hccard hdcard hcd ha hlow hu hdl
    (fun E ↦ Satisfies E familySentence ∧ Satisfies E (countablePowerSentence n) ∧ V E) ?_
  intro G hG
  let Q := cohenPoset L.carrier (alephNatIn L.carrier (k + 3)) (alephNatIn_mem (k + 3))
  have hccc : HasCCC L.carrier Q := cohenPoset_hasCCC (alephNatIn_mem _)
  exact ⟨hw G hG, (satisfies_countablePowerSentence_iff n).mpr
    (hsL.preserve (subset_genericExtension Q hG.one_mem) (ccc_alephOmegaIn_eq L Q hccc hG)
      (fun hm hcard _ ↦ ccc_cardSuccIn_eq L Q hccc hG hm hcard)), hfinal L Q hccc hG hUL⟩

/-- Raise both higher powers and the continuum while retaining the old
lower bound on the number of countable sequences in ℵ_ω. -/
theorem exists_ctm_singular_peak_gap (k n : ℕ) (M : CTM.{u})
    (hCH : CHIn M.carrier) (hp : PowerOneLeTwoIn M.carrier) (hs : CountablePowerIn M.carrier n) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (k + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧
      Satisfies N.carrier familySentence ∧ Satisfies N.carrier (countablePowerSentence n) := by
  obtain ⟨N, hc, hl, hu, hf, hseq, _⟩ := exists_ctm_singular_peak_gap_with k n M hCH hp hs
    (fun _ ↦ True) (fun _ ↦ True) trivial (by intros; trivial) (by intros; trivial)
  exact ⟨N, hc, hl, hu, hf, hseq⟩

/-- The combined certificate requires an initial model with local cardinal
arithmetic at ℵ₀ and ℵ₁ and a lower bound at ℵ_ω. -/
def singularFamilyPeakGapConsistentWithZFC (n : ℕ)
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ PowerOneLeTwoIn M.carrier ∧
      CountablePowerIn M.carrier (n + 1)) :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 ∧
      Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω)) ∧
      Order.succ^[n] (Cardinal.aleph.{0} ω) < (Cardinal.aleph.{0} ω) ^ ℵ₀) where
  sentence := (continuumAtSentence 7).and (powerAleph1GeDoubleSuccSentence.and
    ((.not powerAleph1EqPowerContinuumSentence : ZFFormula).and
      (familySentence.and (countablePowerSentence (n + 1)))))
  isSentence := by
    change max 0 (max 0 (max 0 (max 0 (countablePowerSentence (n + 1)).freeBound))) = 0
    rw [show (countablePowerSentence (n + 1)).freeBound = 0 from
      isSentence_countablePowerSentence (n + 1)]
    rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeDoubleSuccSentence_univ_iff
      (and_congr satisfies_powerAleph1LtPowerContinuumSentence_univ_iff
        (and_congr (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)
          (satisfies_countablePowerSentence_univ_iff n))))
  model := by
    obtain ⟨M, hCH, hp, hs⟩ := h
    exact exists_ctm_singular_peak_gap 4 (n + 1) M hCH hp hs

assert_standard_axioms exists_ctm_singular_peak_gap_with
assert_standard_axioms exists_ctm_singular_peak_gap
assert_standard_axioms singularFamilyPeakGapConsistentWithZFC

end TopologyByExample.Forcing.Singular

end
end _Consolidated_002
