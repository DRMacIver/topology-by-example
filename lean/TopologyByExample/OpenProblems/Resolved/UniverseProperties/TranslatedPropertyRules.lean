/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Forcing.Precaliber.Universe
import TopologyByExample.OpenProblems.Resolved.MultiCatLayer036
import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
import TopologyByExample.Theorems.TwoColumnCardinals
import TopologyByExample.Theorems.UniverseProperties.AlphaSplittingNumber
import TopologyByExample.Theorems.UniverseProperties.ClosedPartition
import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds
import TopologyByExample.Theorems.UniverseProperties.MengerProducts
import TopologyByExample.Theorems.UniverseProperties.SlalomBounds
import TopologyByExample.Theorems.UniverseProperties.SupportedSplittingNumber

/-!
# Topological properties of universes: rules for the properties with a translation

The thirteen properties `BN`, `X`, `D`, `C`, `Hu`, `Me`, `R`, `M`, `E`, `Z`, `Co`, `O` and `Pa` are
equivalent to statements about cardinals, sets of reals or trees. The theorems of this file are the
rules which have one of them or its negation as their conclusion.

A theorem is named after its rule: `BN_imp_not_C` is the rule `BN => ~C`, and
`TC_and_not_BN_imp_C` is the rule `TC, ~BN => C`. The continuum hypothesis is written `𝔠 = ℵ₁` and
called `ch` in names. The rules are listed in `notes/forcing/universe-properties.yaml` and
`notes/forcing/universe-principles.yaml`; those marked `published` there which need more than the
library has are not stated.

`Co` is equivalent to Martin's axiom at `ℵ₁`. One direction is the theorem of Todorčević and
Veličković that Martin's axiom holds at `ℵ₁` if every ccc poset of size at most `ℵ₁` has precaliber
`ℵ₁`.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniverseProperty

open CardinalCharacteristics OpenProblems.Solutions UniversePrinciple

/-! ### Set-theoretic hypotheses -/

/-- Rule `ch => BN`. -/
theorem ch_imp_BN (h : (𝔠 : Cardinal.{0}) = ℵ₁) : BN := BN_iff.mpr h

/-- Rule `~ch => ~BN`. -/
theorem not_ch_imp_not_BN (h : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ¬BN := fun hb ↦ h (BN_iff.mp hb)

/-- Rule `continuum-power-aleph-one => ~X`. -/
theorem two_pow_aleph_one_eq_imp_not_X (h : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : ¬X :=
  fun hx ↦ (X_iff.mp hx).ne' h

/-- Rule `~continuum-power-aleph-one => X`. -/
theorem not_two_pow_aleph_one_eq_imp_X (h : ¬(2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : X := by
  refine X_iff.mpr (lt_of_le_of_ne ?_ (Ne.symm h))
  rw [← two_power_aleph0]
  exact power_le_power_left two_ne_zero (aleph0_le_aleph 1)

/-- Rule `splitting-number-aleph-one => D`. -/
theorem splittingNumber_eq_imp_D (h : splittingNumber = ℵ₁) : D := D_iff.mpr h

/-- Rule `~splitting-number-aleph-one => ~D`. -/
theorem not_splittingNumber_eq_imp_not_D (h : ¬splittingNumber = ℵ₁) : ¬D :=
  fun hd ↦ h (D_iff.mp hd)

/-- Rule `tower-number-aleph-one => ~C`. -/
theorem towerNumber_eq_imp_not_C (h : towerNumber = ℵ₁) : ¬C := fun hc ↦ (C_iff.mp hc).ne' h

/-- Rule `~tower-number-aleph-one => C`. -/
theorem not_towerNumber_eq_imp_C (h : ¬towerNumber = ℵ₁) : C :=
  C_iff.mpr (aleph_one_le_towerNumber.lt_of_ne' h)

/-- Rule `bounding-number-aleph-one => ~Hu`. -/
theorem boundingNumber_eq_imp_not_Hu (h : boundingNumber = ℵ₁) : ¬Hu :=
  fun hc ↦ (Hu_iff.mp hc).ne' h

/-- Rule `~bounding-number-aleph-one => Hu`. -/
theorem not_boundingNumber_eq_imp_Hu (h : ¬boundingNumber = ℵ₁) : Hu :=
  Hu_iff.mpr (aleph_one_le_boundingNumber.lt_of_ne' h)

/-- Rule `dominating-number-aleph-one => ~Me`. -/
theorem dominatingNumber_eq_imp_not_Me (h : dominatingNumber = ℵ₁) : ¬Me :=
  fun hc ↦ (Me_iff.mp hc).ne' h

/-- Rule `~dominating-number-aleph-one => Me`. -/
theorem not_dominatingNumber_eq_imp_Me (h : ¬dominatingNumber = ℵ₁) : Me :=
  Me_iff.mpr (aleph_one_le_dominatingNumber.lt_of_ne' h)

/-- Rule `meagre-covering-aleph-one => ~R`. -/
theorem meagreCoveringNumber_eq_imp_not_R (h : meagreCoveringNumber = ℵ₁) : ¬R :=
  fun hc ↦ (R_iff.mp hc).ne' h

/-- Rule `~meagre-covering-aleph-one => R`. -/
theorem not_meagreCoveringNumber_eq_imp_R (h : ¬meagreCoveringNumber = ℵ₁) : R :=
  R_iff.mpr (aleph_one_le_meagreCoveringNumber.lt_of_ne' h)

/-- Rule `meagre-uniformity-aleph-one => ~M`. -/
theorem meagreUniformityNumber_eq_imp_not_M (h : meagreUniformityNumber = ℵ₁) : ¬M :=
  fun hc ↦ (M_iff.mp hc).ne' h

/-- Rule `~meagre-uniformity-aleph-one => M`. -/
theorem not_meagreUniformityNumber_eq_imp_M (h : ¬meagreUniformityNumber = ℵ₁) : M :=
  M_iff.mpr (aleph_one_le_meagreUniformityNumber.lt_of_ne' h)

/-- Rule `borel-conjecture => Z`. -/
theorem BC_imp_Z (h : BC) : Z := Z_iff.mpr h

/-- Rule `martins-axiom-aleph-one => Co`. -/
theorem MA1_imp_Co (h : MA1) : Co :=
  fun _ _ _ hs ↦ CompactHausdorff.maAlephOne_corsonCompact_ccc_metrizable h hs

/-- Rule `Co => martins-axiom-aleph-one`, by the theorem of Todorčević and Veličković. -/
theorem Co_imp_MA1 (h : Co) : MA1 :=
  CccPrecaliber.martinsAxiomKappa_aleph_one_iff_not_existsCccComplex.mpr (Co_iff.mp h)

/-- Rule `ch => ~Co`. -/
theorem ch_imp_not_Co (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬Co := fun hc ↦
  KunenChCorson.not_metrizableSpace (h := h)
    (hc _ inferInstance KunenChCorson.countableChainCondition)

/-- Rule `binary-souslin-tree => ~O`. -/
theorem SouslinTree_imp_not_O (h : SouslinTree) : ¬O := fun ho ↦ O_iff.mp ho h

/-- Rule `martins-axiom-aleph-one => O`. -/
theorem MA1_imp_O (h : MA1) : O :=
  O_iff.mpr (SetTheory.not_existsBinarySouslinTree_of_maAlephOne h)

/-- Rule `ch => Pa`. -/
theorem ch_imp_Pa (h : (𝔠 : Cardinal.{0}) = ℵ₁) : Pa :=
  Pa_iff.mpr (intervalAlephOnePartition_of_ch h)

/-! ### Rules between the properties with a translation -/

/-- Rule `BN => X`. -/
theorem BN_imp_X (h : BN) : X := X_iff.mpr (BN_iff.mp h ▸ cantor _)

/-- Rule `BN => D`. -/
theorem BN_imp_D (h : BN) : D := D_iff.mpr
  ((splittingNumber_le_continuum.trans (BN_iff.mp h).le).antisymm aleph_one_le_splittingNumber)

/-- Rule `BN => ~C`. -/
theorem BN_imp_not_C (h : BN) : ¬C := fun hc ↦
  ((C_iff.mp hc).trans_le TopologyByExample.towerNumber_le_continuum).ne' (BN_iff.mp h)

/-- Rule `BN => ~Me`. -/
theorem BN_imp_not_Me (h : BN) : ¬Me := fun hc ↦
  ((Me_iff.mp hc).trans_le dominatingNumber_le_continuum).ne' (BN_iff.mp h)

/-- Rule `BN => ~M`. -/
theorem BN_imp_not_M (h : BN) : ¬M := fun hc ↦
  ((M_iff.mp hc).trans_le meagreUniformityNumber_le_continuum).ne' (BN_iff.mp h)

/-- Rule `BN => Pa`. -/
theorem BN_imp_Pa (h : BN) : Pa := ch_imp_Pa (BN_iff.mp h)

/-- Rule `X => E`. -/
theorem X_imp_E (h : X) : E :=
  (TopologicalAlternatives.of_continuum_lt_two_pow_aleph_one (X_iff.mp h)).1

/-- Rule `C => ~E`. -/
theorem C_imp_not_E (h : C) : ¬E := TopologicalAlternatives.restrictions.2.1 h

/-- Rule `C => ~D`. -/
theorem C_imp_not_D (h : C) : ¬D := fun hd ↦
  ((C_iff.mp h).trans_le towerNumber_le_splittingNumber).ne' (D_iff.mp hd)

/-- Rule `C => Hu`. -/
theorem C_imp_Hu (h : C) : Hu :=
  Hu_iff.mpr ((C_iff.mp h).trans_le CardinalCharacteristics.towerNumber_le_boundingNumber)

/-- Rule `C => R`. -/
theorem C_imp_R (h : C) : R :=
  TopologicalAlternatives.smallLindelofRothberger_of_smallNormalCompactness h

private theorem lt_splittingNumber (h : ¬D) : ℵ₁ < splittingNumber :=
  aleph_one_le_splittingNumber.lt_of_ne' fun hs ↦ h (D_iff.mpr hs)

/-- Rule `~D => M`. -/
theorem not_D_imp_M (h : ¬D) : M :=
  M_iff.mpr ((lt_splittingNumber h).trans_le splittingNumber_le_meagreUniformityNumber)

/-- Rule `~D => Me`. -/
theorem not_D_imp_Me (h : ¬D) : Me :=
  Me_iff.mpr ((lt_splittingNumber h).trans_le splittingNumber_le_dominatingNumber)

/-- Rule `Hu => M`. -/
theorem Hu_imp_M (h : Hu) : M :=
  M_iff.mpr ((Hu_iff.mp h).trans_le boundingNumber_le_meagreUniformityNumber)

/-- Rule `Hu => Me`. -/
theorem Hu_imp_Me (h : Hu) : Me :=
  Me_iff.mpr ((Hu_iff.mp h).trans_le boundingNumber_le_dominatingNumber)

/-- Rule `R => Me`. -/
theorem R_imp_Me (h : R) : Me :=
  Me_iff.mpr ((R_iff.mp h).trans_le meagreCoveringNumber_le_dominatingNumber)

/-- Rule `R => ~Z`. -/
theorem R_imp_not_Z (h : R) : ¬Z := TopologicalAlternatives.restrictions.2.2 h

/-- Rule `Z => Hu`. -/
theorem Z_imp_Hu (h : Z) : Hu := not_boundingNumber_eq_imp_Hu fun hb ↦
  TopologicalAlternatives.not_metrizableRothbergerCountable_of_bounding hb h

/-- Rule `Pa => ~Me`. A partition of the unit interval into `ℵ₁` closed sets gives `𝔡 = ℵ₁`. -/
theorem Pa_imp_not_Me (h : Pa) : ¬Me :=
  dominatingNumber_eq_imp_not_Me (Pa_iff.mp h).dominatingNumber_eq

/-- Rule `Co => O`. -/
theorem Co_imp_O (h : Co) : O := O_iff.mpr fun ht ↦
  Co_iff.mp h (existsCccComplex_of_existsBinarySouslinTree ht)

/-- Rule `Co => C`. -/
theorem Co_imp_C (h : Co) : C := (TopologicalAlternatives.of_maAlephOne (Co_imp_MA1 h)).2.1

/-- Rule `martins-axiom-sigma-centred, ~ch => ~Pa`, from `𝔱 = 𝔠`. -/
theorem TC_and_not_ch_imp_not_Pa (h : TC) (hn : ¬(𝔠 : Cardinal.{0}) = ℵ₁) : ¬Pa := fun hp ↦
  Pa_imp_not_Me hp (Hu_imp_Me (C_imp_Hu (not_towerNumber_eq_imp_C fun ht ↦ hn (h.symm.trans ht))))

/-! ### Rules whose hypotheses contain other properties -/

/-- Rule `K => Hu`. -/
theorem K_imp_Hu (h : K) : Hu := not_boundingNumber_eq_imp_Hu fun hb ↦
  TopologicalAlternatives.not_perfectlyNormal_of_boundingNumber_eq hb h

/-- Rule `F => E`. The Niemytzki plane over an uncountable `Q`-set is normal, and its axis is not
separated. -/
theorem F_imp_E (h : F) : E := by
  refine E_iff.mpr fun ⟨Q, hQ, hQs⟩ ↦ ?_
  have hc : ℵ₁ ≤ #Q := by
    rw [← succ_aleph0, Order.succ_le_iff]
    exact not_le.mp fun h ↦ hQ (le_aleph0_iff_set_countable.mp h)
  obtain ⟨P, hPQ, hP⟩ := le_mk_iff_exists_subset.mp hc
  let e : (ℕ → Bool) → ℝ := fun x ↦ (cantorSetHomeomorphNatToBool.symm x).val
  have he : IsClosedEmbedding e := isClosed_cantorSet.isClosedEmbedding_subtypeVal.comp
    cantorSetHomeomorphNatToBool.symm.isClosedEmbedding
  have hR : IsRealQSet (e '' P) := fun S hS ↦ by
    obtain ⟨K, hK, hKS⟩ := hQs.mono hPQ (e ⁻¹' S) fun x hx ↦ by
      obtain ⟨y, hy, hxy⟩ := hS hx
      exact he.injective hxy ▸ hy
    refine ⟨fun n ↦ e '' K n, fun n ↦ he.isClosedMap _ (hK n), ?_⟩
    simp only [← image_inter he.injective, ← image_iUnion, ← hKS]
    exact (image_preimage_eq_of_subset (hS.trans (image_subset_range e P))).symm
  have hcard : #(e '' P) = ℵ₁ := (mk_image_eq he.injective).trans hP
  have := NiemytzkiOver.normalSpace hR
  exact NiemytzkiQSet.not_separated_axisOver hcard (h (NiemytzkiOver (e '' P)) this inferInstance
    inferInstance _ NiemytzkiOver.isClosed_axisOver NiemytzkiOver.isDiscrete_axisOver
    (NiemytzkiOver.mk_axisOver.trans hcard).le)

/-- Rule `T, ~Hu => X`. -/
theorem T_and_not_Hu_imp_X (hT : T) (h : ¬Hu) : X := by
  have hb : distributivityNumber ≤ ℵ₁ :=
    distributivityNumber_le_boundingNumber.trans (le_of_not_gt fun hb ↦ h (Hu_iff.mpr hb))
  exact X_iff.mpr ((T_iff_library.mp hT).lt_two_pow_distributivityNumber.trans_le
    (power_le_power_left two_ne_zero hb))

/-- The dominating number is at most the continuum. -/
theorem C2_imp_D2 (h : C2) : dominatingNumber ≤ ℵ_ 2 :=
  dominatingNumber_le_continuum.trans h.le

/-- A dominating family of size `ℵ₁` also gives the upper bound `ℵ₂`. -/
theorem not_Me_imp_D2 (h : ¬Me) : dominatingNumber ≤ ℵ_ 2 :=
  (le_of_not_gt (mt Me_iff.mpr h)).trans (aleph_le_aleph.mpr one_le_two)

/-- If `𝔟 = 𝔠` and `𝔡 ≤ ℵ₂`, then the continuum is either `ℵ₁` or `ℵ₂`. -/
theorem BE_and_D2_and_not_BN_imp_C2 (h : BE) (hd : dominatingNumber ≤ ℵ_ 2) (hn : ¬BN) :
    C2 :=
  (h.ge.trans (boundingNumber_le_dominatingNumber.trans hd)).antisymm <| aleph_two_le
    ((aleph_one_le_boundingNumber.trans_eq h).lt_of_ne' (mt BN_iff.mpr hn))

/-- If `𝔡 ≤ ℵ₂` and every `α₂` space is `α₁`, then `𝔰 < 𝔟` gives `𝔰 = ℵ₁`. -/
theorem D2_and_Al_imp_D (hd : dominatingNumber ≤ ℵ_ 2) (h : Al) : D := by
  refine D_iff.mpr (le_antisymm (le_of_not_gt fun hs ↦ ?_) aleph_one_le_splittingNumber)
  obtain ⟨X, _, -, h₂, h₁⟩ := Alpha.exists_two_not_one_of_boundingNumber_le_splittingNumber
    ((boundingNumber_le_dominatingNumber.trans hd).trans (aleph_two_le hs))
  exact h₁ (h X h₂)

/-- If `2 ^ ℵ₂ ≤ 𝔠`, the same bound holds at `ℵ₁`. -/
theorem P2_imp_not_X (h : (2 : Cardinal.{0}) ^ ℵ_ 2 ≤ 𝔠) : ¬X :=
  fun hx ↦ (X_iff.mp hx).not_ge <|
    (power_le_power_left two_ne_zero (aleph_le_aleph.mpr one_le_two)).trans h

/-- A non-null set of size `ℵ₁` bounds the covering number of the meagre ideal. -/
theorem NU_imp_not_R (h : NU) : ¬R :=
  fun hr ↦ (R_iff.mp hr).not_ge (meagreCoveringNumber_le_nullUniformityNumber.trans_eq h)

/-- A nonmeagre set of size `ℵ₁` bounds the covering number of the null ideal. -/
theorem NE_and_not_M_imp_BN (hn : NE) (hm : ¬M) : BN :=
  BN_iff.mpr <| le_antisymm
    ((hn.ge.trans nullCoveringNumber_le_meagreUniformityNumber).trans
      (le_of_not_gt (mt M_iff.mpr hm)))
    (aleph_one_le_nullCoveringNumber.trans_eq hn)

/-- Rule `Al, C2 => D`. -/
theorem Al_and_C2_imp_D (h : Al) (hc : C2) : D :=
  D2_and_Al_imp_D (C2_imp_D2 hc) h

end TopologyByExample.UniverseProperty

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics SelectionPrinciples UniverseProperty

/-! ### Axioms and cardinals -/

/-- Rule `Dia => BN`. -/
theorem Dia_imp_BN (h : Dia) : BN :=
  BN_iff.mpr (OrdinalCombinatorics.Diamond.continuum_hypothesis h)

/-- Rule `Dia => ~O`. -/
theorem Dia_imp_not_O (h : Dia) : ¬O :=
  SouslinTree_imp_not_O (SetTheory.existsBinarySouslinTree_of_diamond h)

/-- Rule `TC, ~BN => C`. -/
theorem TC_and_not_BN_imp_C (h : TC) (hb : ¬BN) : C :=
  not_towerNumber_eq_imp_C fun ht ↦ hb (BN_iff.mpr (h.symm.trans ht))

/-- Rule `PF => Co`. -/
theorem PF_imp_Co (h : PF) : Co :=
  MA1_imp_Co (SetTheory.martinsAxiomKappa_alephOne_of_pfa h)

/-- Rule `C2, NB, T => X`. -/
theorem C2_and_NB_and_T_imp_X (hc : C2) (hN : NB) (hT : T) : X :=
  X_iff.mpr ((T_iff_library.mp hT).lt_two_pow_aleph_one_of_not_tower hc hN)

/-- Rule `CN => ~M`. -/
theorem CN_imp_not_M (h : CN) : ¬M := fun hm ↦ by
  obtain ⟨S, hS, hf⟩ := ConeSpaces.NullCofinalityAlephOne.slalomProperty h
  exact (M_iff.mp hm).not_ge ((meagreUniformityNumber_le_of_slaloms
    (ConeSpaces.mk_omegaOne ▸ aleph0_le_aleph 1) hS hf).trans ConeSpaces.mk_omegaOne.le)

/-- Rule `CN => ~Me`. -/
theorem CN_imp_not_Me (h : CN) : ¬Me := fun hm ↦ by
  obtain ⟨S, -, hf⟩ := ConeSpaces.NullCofinalityAlephOne.slalomProperty h
  exact (Me_iff.mp hm).not_ge ((dominatingNumber_le_of_slaloms hf).trans ConeSpaces.mk_omegaOne.le)

/-! ### Principles of the Cohen, Laver and Miller models -/

/-- Rule `C2, CT => ~Hu`. -/
theorem C2_and_CT_imp_not_Hu (hc : C2) (h : CT) : ¬Hu := fun hHu ↦
  CompactHausdorff.Cohen.not_hypothesis_of_boundingNumber_eq_continuum
    (boundingNumber_le_continuum.antisymm (hc.le.trans (aleph_two_le (Hu_iff.mp hHu)))) h

/-- Rule `LS => D`. -/
theorem LS_imp_D (h : LS) : D := D_iff.mpr h.splittingNumber_eq

/-- Rule `SH => D`. -/
theorem SH_imp_D (h : SH) : D := D_iff.mpr (Alpha.SmallHitting.splittingNumber_eq h)

/-- Rule `MR => ~Hu`. -/
theorem MR_imp_not_Hu (h : MR) : ¬Hu := fun hh ↦
  ((Hu_iff.mp hh).trans_le boundingNumber_le_reapingNumber).ne' (millerReaping_iff.mp h)

/-- Rule `MR => ~R`. -/
theorem MR_imp_not_R (h : MR) : ¬R := fun hr ↦
  ((R_iff.mp hr).trans_le ScaleSets.meagreCoveringNumber_le_reapingNumber).ne'
    (millerReaping_iff.mp h)

/-- Rule `MG => Me`. -/
theorem MG_imp_Me (h : MG) : Me := Me_iff.mpr (MillerGrouping.lt_dominatingNumber h)

/-- Rule `MB => Me`. -/
theorem MB_imp_Me (h : MB) : Me := Me_iff.mpr (MillerApproximation.lt_dominatingNumber h)

/-! ### Countable spread -/

/-- Rule `SR => E`. -/
theorem SR_imp_E (h : SR) : E :=
  E_iff_library.mpr (smallNormalExtent_iff_compact_countableSpread.mpr fun X _ _ _ _ _ _ ↦
    h X inferInstance inferInstance inferInstance inferInstance)

end TopologyByExample.UniversePrinciple
