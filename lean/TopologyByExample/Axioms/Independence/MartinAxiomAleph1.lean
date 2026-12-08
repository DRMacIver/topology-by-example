/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.Joint
public import TopologyByExample.Axioms.MartinsAxiomSmallPosets
public import TopologyByExample.Forcing.Bridge.Poset
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals

/-!
# Martin's axiom at `ℵ₁`: faithfulness and independence

The forcing library expresses Martin's axiom at `ℵ₁` by the first-order sentence
`martinAxiomAleph1Sentence`, equivalent in every transitive model `M` to the internal statement
`MartinAxiomAleph1In M`: every ccc forcing poset of size at most `ℵ₁` in `M`, with a weakest
condition, has a filter in `M` meeting any family in `M` of at most `ℵ₁` dense sets. Elsewhere
Martin's axiom at `ℵ₁` is the Lean proposition
`TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)`, which quantifies over every
nonempty ccc preorder `P : Type` and every family of at most `ℵ₁` open dense sets.

The two statements differ in their posets (size at most `ℵ₁` with a weakest element against
arbitrary size), in their order convention (smaller against larger is stronger), and in their
dense sets (dense against open dense). This file proves that they agree in the ambient universe:
`MartinAxiomAleph1In (Set.univ : Set ZFSet.{0})` holds iff `MartinsAxiomKappa (Cardinal.aleph 1)`
(`martinAxiomAleph1In_univ_iff`). One direction codes a small Lean preorder with a least element
as a forcing poset in the universe (`univPosetOfPreorder`) and uses the reduction of Martin's
axiom to small posets (`martinsAxiomKappa_of_small_orderBot`); the other reads a forcing poset
in the universe as a Lean preorder (`ForcingPoset.Conditions`).

With the library's models this gives `martinAxiomAleph1IndependentOfZFC`: the sentence
`martinAxiomAleph1Sentence`, which says exactly `MartinsAxiomKappa (Cardinal.aleph 1)` when read
in `ZFSet.{0}`, is independent of ZFC. It holds in the model of the finite-support ccc iteration
and fails in the constructible model, where the continuum hypothesis holds.

What these bundles certify is the independence of the set-theoretic sentence. They do not
certify the independence of any statement proved in Lean from `MartinsAxiomKappa
(Cardinal.aleph 1)`: such a proof is a theorem of Lean's type theory, not a derivation from ZFC.

## Main results

* `martinAxiomAleph1In_univ_iff`, `satisfies_martinAxiomAleph1Sentence_univ_iff`.
* `martinAxiomAleph1IndependentOfZFC`.
* `maNotCHConsistentWithZFC`, `maModel4ConsistentWithZFC`, `notMAModel1ConsistentWithZFC`:
  joint certificates with the continuum hypothesis, diamond and club-guessing-star.
* `not_ch_of_martinsAxiomKappa_aleph1`, `not_clubGuessingStar_of_martinsAxiomKappa_aleph1`,
  `not_existsBinarySouslinTree_of_martinsAxiomKappa_aleph1`: library theorems valid in every
  transitive model, specialised to the universe.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open SetTheory OrdinalCombinatorics

/-! ### Faithfulness -/

/-- The internal Martin's axiom at `ℵ₁` in the universe, applied to the forcing poset coded by a
small Lean preorder with a least element, gives a generic filter on the preorder. -/
theorem exists_genericFilter_of_martinAxiomAleph1In_univ
    (hMA : MartinAxiomAleph1In (Set.univ : Set ZFSet.{0})) (P : Type) [Preorder P] [OrderBot P]
    (hPκ : #P ≤ Cardinal.aleph 1) (hccc : CCC P) (D : Set (Set P))
    (hD : ∀ d ∈ D, IsCofinal d) (hDκ : #D ≤ Cardinal.aleph 1) :
    ∃ G : Set P, IsGenericFilter D G := by
  have hCCC : HasCCC (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P) :=
    hasCCC_univPosetOfPreorder fun A hA => hccc A hA
  have hPinj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (univPosetOfPreorder P).P
      (aleph1In (Set.univ : Set ZFSet.{0})) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ, univPosetOfPreorder_P,
      card_preorderConditions]
    exact hPκ
  have h𝒟inj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (codeFamily D)
      (aleph1In (Set.univ : Set ZFSet.{0})) := by
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    exact (card_codeFamily_le D).trans hDκ
  have hdense : ∀ X ∈ codeFamily D, (univPosetOfPreorder P).IsDense X := by
    intro X hX
    obtain ⟨d, hd, rfl⟩ := mem_codeFamily.mp hX
    exact isDense_codeSet (hD d hd)
  obtain ⟨H, -, hHP, hone, hup, hdir, hmeet⟩ :=
    hMA (univPosetOfPreorder P) hCCC hPinj (codeFamily D) (Set.mem_univ _) h𝒟inj hdense
  refine ⟨{a | preorderCode a ∈ H}, ⟨⟨⊥, hone⟩, ?_, ?_⟩, ?_⟩
  · intro a ha b hb
    obtain ⟨r, hrH, hra, hrb⟩ := hdir (preorderCode a) ha (preorderCode b) hb
    obtain ⟨r', rfl⟩ := mem_preorderConditions.mp (hHP hrH)
    exact ⟨r', hrH, univPosetOfPreorder_le_iff.mp hra, univPosetOfPreorder_le_iff.mp hrb⟩
  · intro a b hba ha
    exact hup _ ha _ (preorderCode_mem_preorderConditions b) (univPosetOfPreorder_le_iff.mpr hba)
  · intro d hd
    obtain ⟨p, hpH, hpd⟩ := hmeet _ (mem_codeFamily.mpr ⟨d, hd, rfl⟩)
    obtain ⟨a, ha, rfl⟩ := mem_codeSet.mp hpd
    exact ⟨a, hpH, ha⟩

/-- `MartinsAxiomKappa (Cardinal.aleph 1)` gives the internal Martin's axiom at `ℵ₁` in the
universe. -/
theorem martinAxiomAleph1In_univ_of_martinsAxiomKappa (hMA : MartinsAxiomKappa (Cardinal.aleph 1)) :
    MartinAxiomAleph1In (Set.univ : Set ZFSet.{0}) := by
  intro poset hCCC _ 𝒟 _ h𝒟inj hdense
  have : Nonempty poset.Conditions := ⟨⟨poset.one, poset.one_mem_P⟩⟩
  let D : Set (Set poset.Conditions) :=
    (fun X : ZFSet.{0} => {a : poset.Conditions | a.val ∈ X}) '' (𝒟 : Set ZFSet.{0})
  have hD : ∀ d ∈ D, IsCofinal d := by
    rintro _ ⟨X, hX, rfl⟩ a
    obtain ⟨q, hq, hqa⟩ := hdense X hX a.val a.property
    exact ⟨⟨q, hqa.mem_left⟩, hq, hqa⟩
  have hDκ : #D ≤ Cardinal.lift.{1, 0} (Cardinal.aleph 1) := by
    refine Cardinal.mk_image_le.trans ?_
    have h1 : #((𝒟 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒟) :=
      ZFSet.cardinalMk_coe_sort
    rw [h1, Cardinal.lift_le]
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at h𝒟inj
    exact h𝒟inj
  obtain ⟨G, ⟨⟨g, hg⟩, hdir, hlow⟩, hmeet⟩ :=
    hMA.exists_genericFilter_of_small poset.Conditions
      (fun A hA => ForcingPoset.countable_of_hasCCC_univ hCCC A hA) D hD hDκ
  have hone : (⟨poset.one, poset.one_mem_P⟩ : poset.Conditions) ∈ G :=
    hlow (poset.le_one g.val g.property) hg
  refine ⟨ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, (⟨x, hx⟩ : poset.Conditions) ∈ G) poset.P,
    Set.mem_univ _, ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨poset.one_mem_P, _, hone⟩, ?_, ?_, ?_⟩
  · intro p hp q hq hpq
    obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨hq, hq, hlow (a := ⟨p, hpP⟩) (b := ⟨q, hq⟩) hpq hpG⟩
  · intro p hp q hq
    obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, hqP, hqG⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨z, hzG, hpz, hqz⟩ := hdir _ hpG _ hqG
    exact ⟨z.val, ZFSet.mem_sep.mpr ⟨z.property, z.property, hzG⟩, hpz, hqz⟩
  · intro X hX
    obtain ⟨a, haG, haX⟩ := hmeet _ ⟨X, hX, rfl⟩
    exact ⟨a.val, ZFSet.mem_sep.mpr ⟨a.property, a.property, haG⟩, haX⟩

/-- Martin's axiom at `ℵ₁` computed in the universe `ZFSet.{0}` is
`TopologyByExample.SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)`. -/
theorem martinAxiomAleph1In_univ_iff :
    MartinAxiomAleph1In (Set.univ : Set ZFSet.{0}) ↔ MartinsAxiomKappa (Cardinal.aleph 1) :=
  ⟨fun h => martinsAxiomKappa_of_small_orderBot (Cardinal.aleph0_le_aleph 1)
      fun P _ _ hPκ hccc D hD hDκ => exists_genericFilter_of_martinAxiomAleph1In_univ h P hPκ hccc D
        hD hDκ,
    martinAxiomAleph1In_univ_of_martinsAxiomKappa⟩

/-- The sentence `martinAxiomAleph1Sentence`, read in the universe `ZFSet.{0}`, says
`MartinsAxiomKappa (Cardinal.aleph 1)`. -/
theorem satisfies_martinAxiomAleph1Sentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) martinAxiomAleph1Sentence ↔
      MartinsAxiomKappa (Cardinal.aleph 1) :=
  satisfies_martinAxiomAleph1Sentence_iff.trans martinAxiomAleph1In_univ_iff

/-! ### Independence -/

/-- The constructible model, where the continuum hypothesis holds, refutes Martin's axiom at
`ℵ₁`. -/
theorem exists_ctm_not_martinAxiomAleph1 : ∃ M : CTM.{0}, ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, hCH, -⟩ := exists_ctm_model1_L_profile.{0}
  exact ⟨M, chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- The sentence `martinAxiomAleph1Sentence`, which in the universe `ZFSet.{0}` says
`MartinsAxiomKappa (Cardinal.aleph 1)`, is independent of ZFC. -/
def martinAxiomAleph1IndependentOfZFC :
    IndependentOfZFC (MartinsAxiomKappa (Cardinal.aleph 1)) where
  sentence := martinAxiomAleph1Sentence
  isSentence := isSentence_martinAxiomAleph1Sentence
  faithful := satisfies_martinAxiomAleph1Sentence_univ_iff
  model := let ⟨M, h⟩ := exists_ctm_martinAxiomAleph1.{0}
    ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr h⟩
  model_not := let ⟨M, h⟩ := exists_ctm_not_martinAxiomAleph1
    ⟨M, fun hs => h (satisfies_martinAxiomAleph1Sentence_iff.mp hs)⟩

/-! ### Joint certificates -/

/-- A model of Martin's axiom for `ℵ₁` with `𝔠 = ℵ₂` satisfies the sentence for Martin's axiom
at `ℵ₁` and refutes the sentences for the continuum hypothesis, diamond and club-guessing-star. -/
theorem exists_ctm_ma_not_ch_not_diamond_not_clubGuessingStar :
    ∃ M : CTM.{0}, Satisfies M.carrier martinAxiomAleph1Sentence ∧
      ¬ Satisfies M.carrier chSentence ∧ ¬ Satisfies M.carrier diamondSentence ∧
      ¬ Satisfies M.carrier clubGuessingStarSentence := by
  obtain ⟨M, hCH, _, _, _, _, _, _, _, _, hD, _, hC, hMA⟩ :=
    exists_ctm_model4_ma_aleph1_profile.{0}
  exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
    fun hs => hCH (satisfies_chSentence_iff.mp hs),
    fun hs => hD (satisfies_diamondSentence_iff.mp hs),
    fun hs => hC (satisfies_clubGuessingStarSentence_iff.mp hs)⟩

/-- The constructible model refutes the sentence for Martin's axiom at `ℵ₁` and satisfies the
sentences for the continuum hypothesis, diamond and club-guessing-star. -/
theorem exists_ctm_not_ma_ch_diamond_clubGuessingStar :
    ∃ M : CTM.{0}, ¬ Satisfies M.carrier martinAxiomAleph1Sentence ∧
      Satisfies M.carrier chSentence ∧ Satisfies M.carrier diamondSentence ∧
      Satisfies M.carrier clubGuessingStarSentence := by
  obtain ⟨M, hCH, _, _, _, _, _, _, _, _, hD, _, hC, _⟩ := exists_ctm_model1_L_profile.{0}
  exact ⟨M, fun hs => chIn_implies_not_martinAxiomAleph1In hCH
      (satisfies_martinAxiomAleph1Sentence_iff.mp hs),
    satisfies_chSentence_iff.mpr hCH, satisfies_diamondSentence_iff.mpr hD,
    satisfies_clubGuessingStarSentence_iff.mpr hC⟩

/-- The conjunction of the sentences for Martin's axiom at `ℵ₁` and for the negation of the
continuum hypothesis, which in the universe `ZFSet.{0}` says
`MartinsAxiomKappa (Cardinal.aleph 1) ∧ ¬ 𝔠 = ℵ₁`, holds in a countable transitive model of
ZFC. -/
def maNotCHConsistentWithZFC :
    ConsistentWithZFC
      (MartinsAxiomKappa (Cardinal.aleph 1) ∧ ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and chIndependentOfZFC.consistentNot
    (let ⟨M, hMA, hCH, _⟩ := exists_ctm_ma_not_ch_not_diamond_not_clubGuessingStar; ⟨M, hMA, hCH⟩)

/-- The conjunction of the sentences for Martin's axiom at `ℵ₁` and for the negations of the
continuum hypothesis, diamond and club-guessing-star, which in the universe `ZFSet.{0}` says
`MartinsAxiomKappa (Cardinal.aleph 1) ∧ ¬ 𝔠 = ℵ₁ ∧ ¬ Diamond ∧ ¬ ClubGuessingStar`, holds in a
countable transitive model of ZFC (a model of Martin's axiom for `ℵ₁` with `𝔠 = ℵ₂`). -/
def maModel4ConsistentWithZFC :
    ConsistentWithZFC
      (MartinsAxiomKappa (Cardinal.aleph 1) ∧
        (¬ Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ ¬ Diamond ∧ ¬ ClubGuessingStar)) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and model4ConsistentWithZFC
    (by
      obtain ⟨M, hMA, hCH, hD, hC⟩ := exists_ctm_ma_not_ch_not_diamond_not_clubGuessingStar
      exact ⟨M, hMA, hCH, hD, hC⟩)

/-- The conjunction of the sentences for the negation of Martin's axiom at `ℵ₁` and for the
continuum hypothesis, diamond and club-guessing-star, which in the universe `ZFSet.{0}` says
`¬ MartinsAxiomKappa (Cardinal.aleph 1) ∧ 𝔠 = ℵ₁ ∧ Diamond ∧ ClubGuessingStar`, holds in a
countable transitive model of ZFC (the constructible model). -/
def notMAModel1ConsistentWithZFC :
    ConsistentWithZFC
      (¬ MartinsAxiomKappa (Cardinal.aleph 1) ∧
        (Cardinal.continuum.{0} = Cardinal.aleph 1 ∧ Diamond ∧ ClubGuessingStar)) :=
  martinAxiomAleph1IndependentOfZFC.consistentNot.and model1ConsistentWithZFC
    (by
      obtain ⟨M, hMA, hCH, hD, hC⟩ := exists_ctm_not_ma_ch_diamond_clubGuessingStar
      exact ⟨M, hMA, hCH, hD, hC⟩)

/-! ### Library theorems specialised to the universe -/

/-- Martin's axiom at `ℵ₁` refutes the continuum hypothesis: the library's theorem
`chIn_implies_not_martinAxiomAleph1In`, valid in every transitive model, read in the universe
`ZFSet.{0}`. -/
theorem not_ch_of_martinsAxiomKappa_aleph1 (h : MartinsAxiomKappa (Cardinal.aleph 1)) :
    ¬ Cardinal.continuum.{0} = Cardinal.aleph 1 := fun hCH =>
  chIn_implies_not_martinAxiomAleph1In (chIn_univ_iff.mpr hCH) (martinAxiomAleph1In_univ_iff.mpr h)

/-- Martin's axiom at `ℵ₁` refutes club-guessing-star: the library's theorem
`martinAxiomAleph1In_implies_not_clubGuessingStarIn`, valid in every transitive model, read in
the universe `ZFSet.{0}`. -/
theorem not_clubGuessingStar_of_martinsAxiomKappa_aleph1
    (h : MartinsAxiomKappa (Cardinal.aleph 1)) : ¬ ClubGuessingStar := fun hC =>
  martinAxiomAleph1In_implies_not_clubGuessingStarIn (martinAxiomAleph1In_univ_iff.mpr h)
    (clubGuessingStarIn_univ_iff.mpr hC)

/-- Martin's axiom at `ℵ₁` refutes the existence of a normal binary Souslin tree: the library's
theorem `martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn`, valid in every transitive
model, read in the universe `ZFSet.{0}`. -/
theorem not_existsBinarySouslinTree_of_martinsAxiomKappa_aleph1
    (h : MartinsAxiomKappa (Cardinal.aleph 1)) : ¬ SuslinLine.ExistsBinarySouslinTree :=
  fun hS => martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn
    (martinAxiomAleph1In_univ_iff.mpr h) (existsBinarySouslinTreeIn_univ_iff.mpr hS)

end TopologyByExample.Forcing
