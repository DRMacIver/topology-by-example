/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.AlphaHittingFamilies
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.OpenProblems.Resolved.AlphaImplicationsLaver
import TopologyByExample.OpenProblems.Resolved.MillerSolutions
import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.OpenProblems.Resolved.UniverseRules
import TopologyByExample.Theorems.UniverseProperties.MengerProducts

/-!
# Topological properties of universes: products of Menger sets and `α`-spaces

Rules with conclusion `Mp`, that products of Menger sets of reals are Menger, or `Al`, that every
`α₂` space is `α₁`, or the negation of one of them. If `𝔡 ≤ 𝔯` then `Mp` fails
(`dominatingNumber_le_reapingNumber_imp_not_Mp`), and most rules against `Mp` compare these two
cardinals. A theorem is named after its rule.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniverseProperty

open CardinalCharacteristics OpenProblems.Solutions UniversePrinciple

/-! ### Products of Menger sets -/

/-- If `𝔡 ≤ 𝔯` then `Mp` fails. -/
theorem dominatingNumber_le_reapingNumber_imp_not_Mp (h : dominatingNumber ≤ reapingNumber) :
    ¬Mp := fun hm ↦ by
  refine ScaleSets.not_mengerProductive_of_dominatingNumber_le_reapingNumber h
    (CoverGames.mengerProductive_iff_real.mpr fun A B hA hB ↦ ?_)
  exact TbeOp0145.isMengerSpace_iff_wins.mp
    (hm A B (TbeOp0145.isMengerSpace_iff_wins.mpr hA) (TbeOp0145.isMengerSpace_iff_wins.mpr hB))

/-- Rule `dominating-number-aleph-one => ~Mp`. -/
theorem dominatingNumber_eq_imp_not_Mp (h : dominatingNumber = ℵ₁) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp (h.trans_le aleph_one_le_reapingNumber)

/-- Rule `~Me => ~Mp`. -/
theorem not_Me_imp_not_Mp (h : ¬Me) : ¬Mp :=
  dominatingNumber_eq_imp_not_Mp (not_not.mp fun hd ↦ h (not_dominatingNumber_eq_imp_Me hd))

/-- Rule `tower-number-continuum => ~Mp`. -/
theorem TC_imp_not_Mp (h : TC) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp <| (dominatingNumber_le_continuum.trans h.ge).trans
    (CardinalCharacteristics.towerNumber_le_boundingNumber.trans boundingNumber_le_reapingNumber)

/-- A maximal reaping number rules out the Menger product property. -/
theorem RC_imp_not_Mp (h : reapingNumber = 𝔠) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp (dominatingNumber_le_continuum.trans h.ge)

/-- A dominating family of size at most ℵ₂ bounds the splitting number. -/
theorem D2_imp_S2 (h : dominatingNumber ≤ ℵ_ 2) : splittingNumber ≤ ℵ_ 2 :=
  splittingNumber_le_dominatingNumber.trans h

/-- A dominating family of size at most ℵ₂ and a large bounding number rule out
the Menger product property. -/
theorem D2_Hu_imp_not_Mp (h : dominatingNumber ≤ ℵ_ 2) (hb : Hu) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp
    (h.trans ((aleph_two_le (Hu_iff.mp hb)).trans boundingNumber_le_reapingNumber))

/-- The analogous conclusion follows when the covering number for category is large. -/
theorem D2_R_imp_not_Mp (h : dominatingNumber ≤ ℵ_ 2) (hr : R) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp
    (h.trans ((aleph_two_le (R_iff.mp hr)).trans ScaleSets.meagreCoveringNumber_le_reapingNumber))

/-- Rule `~bounding-number-aleph-one, continuum-aleph-two => ~Mp`. -/
theorem not_boundingNumber_eq_and_C2_imp_not_Mp (h : ¬boundingNumber = ℵ₁) (hc : C2) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp <|
    (dominatingNumber_le_continuum.trans hc.le).trans
      ((aleph_two_le (aleph_one_le_boundingNumber.lt_of_ne' h)).trans
        boundingNumber_le_reapingNumber)

/-- Rule `~meagre-covering-aleph-one, continuum-aleph-two => ~Mp`. -/
theorem not_meagreCoveringNumber_eq_and_C2_imp_not_Mp (h : ¬meagreCoveringNumber = ℵ₁)
    (hc : C2) : ¬Mp :=
  dominatingNumber_le_reapingNumber_imp_not_Mp <|
    (dominatingNumber_le_continuum.trans hc.le).trans
      ((aleph_two_le (aleph_one_le_meagreCoveringNumber.lt_of_ne' h)).trans
        ScaleSets.meagreCoveringNumber_le_reapingNumber)

/-- Rule `BN => ~Mp`. -/
theorem BN_imp_not_Mp (h : BN) : ¬Mp := not_Me_imp_not_Mp (BN_imp_not_Me h)

/-- Rule `Al => ~Mp`. -/
theorem Al_imp_not_Mp (h : Al) : ¬Mp := fun hMp ↦ by
  have hlt : reapingNumber < dominatingNumber :=
    lt_of_not_ge fun hle ↦ dominatingNumber_le_reapingNumber_imp_not_Mp hle hMp
  obtain ⟨X, _, -, h2, h1⟩ := Alpha.exists_two_not_one_of_boundingNumber_lt
    (boundingNumber_le_reapingNumber.trans_lt hlt)
  exact h1 (h X h2)

/-- Rule `miller-principles => Mp`. -/
theorem MR_and_MG_and_MB_imp_Mp (hr : MR) (hg : MG) (hb : MB) : Mp :=
  Miller.productive ⟨hr, hg, hb⟩

/-! ### `α`-spaces -/

/-- Rule `~Hu => ~Al`. -/
theorem not_Hu_imp_not_Al (h : ¬Hu) : ¬Al :=
  OpenProblems.UniverseRules.not_twoOne_of_boundingNumber_eq
    (not_not.mp fun hb ↦ h (not_boundingNumber_eq_imp_Hu hb))

/-- Rule `BN => ~Al`. -/
theorem BN_imp_not_Al (h : BN) : ¬Al := not_Hu_imp_not_Al fun hh ↦ BN_imp_not_Me h (Hu_imp_Me hh)

/-- Rule `laver-principles => Al`. -/
theorem SH_and_Hu_imp_Al (hs : SH) (hh : Hu) : Al :=
  OpenProblems.AlphaImplications.twoOne_of_laver ⟨hs, (Hu_iff.mp hh).ne'⟩

end TopologyByExample.UniverseProperty
