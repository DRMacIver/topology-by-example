/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
public import TopologyByExample.Theorems.UltrafilterTower.Tower
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Axioms.Independence.DiamondStat
import TopologyByExample.Axioms.PFAConsequences
import TopologyByExample.Forcing.UltrafilterTower.PPointTower
import TopologyByExample.OpenProblems.Resolved.InternalForms.NullCofinality
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MengerAlphaRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.Theorems.MillerCardinals
import TopologyByExample.Theorems.UltrafilterTower.Bounding
import TopologyByExample.Theorems.UniverseProperties.DistributivityBounds
import TopologyByExample.Theorems.UniverseProperties.MartinTowerNormal
import TopologyByExample.Theorems.UniverseProperties.ReapingGroupwiseDensity
import TopologyByExample.Theorems.UniverseProperties.Selective
import TopologyByExample.Theorems.UniverseProperties.SlalomBounds
import TopologyByExample.Theorems.UniverseProperties.StationaryPrediction
import TopologyByExample.Theorems.UniverseProperties.TowerTreeFamily
import TopologyByExample.Theorems.UniverseProperties.TwoColumnNull

/-!
# Topological properties of universes: rules for the principles

The rules of `notes/forcing/universe-principles.yaml` whose conclusion is a principle or the
negation of one. A theorem is named after its rule: `C_and_NS_imp_NM` is the rule `C, NS => NM`.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics SelectionPrinciples UniverseProperty

/-! ### Axioms -/

/-- Rule `DS => Dia`. -/
theorem DS_imp_Dia (h : DS) : Dia := Forcing.diamondIn_univ_iff.mp
  (Forcing.diamondStatIn_implies_diamondIn (Forcing.diamondStatIn_univ_iff.mpr h))

/-- Rule `PF => OC`. -/
theorem PF_imp_OC (h : PF) : OC := SetTheory.oca_of_pfa h

/-- `PF` implies `MA1`. -/
theorem PF_imp_MA1 (h : PF) : MA1 := SetTheory.martinsAxiomKappa_alephOne_of_pfa h

/-- Rule `PF => ~NT`. -/
theorem PF_imp_not_NT (h : PF) : ¬NT := SetTheory.not_existsNSVTower_of_pfa h

/-- Rule `OC => O1`. -/
theorem OC_imp_O1 (h : OC) : O1 := SetTheory.ocaAleph1_of_oca h

/-- Rule `BN => MF`. -/
theorem BN_imp_MF (h : BN) : MF := existsMonotoneFreeInjection_of_ch (BN_iff.mp h)

/-- Rule `MF => ~O1`. -/
theorem MF_imp_not_O1 (h : MF) : ¬O1 := ExistsMonotoneFreeInjection.not_ocaAleph1 h

/-! ### Values of cardinals -/

/-- Rule `BN => TC`. -/
theorem BN_imp_TC (h : BN) : TC := TopologyByExample.towerNumber_le_continuum.antisymm
  ((BN_iff.mp h).trans_le aleph_one_le_towerNumber)

/-- Rule `BN => ~C2`. -/
theorem BN_imp_not_C2 (h : BN) : ¬C2 := fun hc ↦
  (aleph_lt_aleph.mpr one_lt_two).ne ((BN_iff.mp h).symm.trans hc)

/-- Rule `C2, C => TC`. -/
theorem C2_and_C_imp_TC (hc : C2) (h : C) : TC :=
  TopologyByExample.towerNumber_le_continuum.antisymm (hc.trans_le (aleph_two_le (C_iff.mp h)))

/-- Rule `MG, MR => C2`. -/
theorem MG_and_MR_imp_C2 (hg : MG) (hr : MR) : C2 :=
  continuum_eq_aleph_two_of_millerReaping_of_millerGrouping hr hg

/-- Rule `TC => BE`. -/
theorem TC_imp_BE (h : TC) : BE :=
  boundingNumber_le_continuum.antisymm (h.ge.trans towerNumber_le_boundingNumber)

/-- Rule `BN => BE`. -/
theorem BN_imp_BE (h : BN) : BE := TC_imp_BE (BN_imp_TC h)

/-- Rule `C2, Hu => BE`. -/
theorem C2_and_Hu_imp_BE (hc : C2) (h : Hu) : BE :=
  boundingNumber_le_continuum.antisymm (hc.le.trans (aleph_two_le (Hu_iff.mp h)))

/-- Rule `BN => NE`. -/
theorem BN_imp_NE (h : BN) : NE :=
  nullCoveringNumber_le_continuum.antisymm
    ((BN_iff.mp h).trans_le aleph_one_le_nullCoveringNumber)

/-- Rule `BN => CN`. -/
theorem BN_imp_CN (h : BN) : CN :=
  ConeSpaces.slalomProperty_iff_nullCofinalityAlephOne.mp
    (exists_slaloms_of_ch (BN_iff.mp h) ConeSpaces.mk_omegaOne)

/-- Rule `CN => LC`. -/
theorem CN_imp_LC (h : CN) : LC :=
  (ConeSpaces.NullCofinalityAlephOne.slalomProperty h).strongLindelofCones.lindelofCones

/-! ### Towers -/

/-- Rule `TT => TF`. -/
theorem TT_imp_TF (h : TT) : TF := ExistsTowerTree.largeTowerFamily h

/-- Rule `J => ~NM`. -/
theorem J_imp_not_NM (h : J) : ¬NM := fun hn ↦
  OrdinalCombinatorics.ExistsMartinNSVTower.not_separableCompletelyNormalTightness hn
    (J_iff_library.mp h)

/-- Rule `NM => NS`. -/
theorem NM_imp_NS (h : NM) : NS :=
  OrdinalCombinatorics.ExistsMartinNSVTower.existsSigmaCentredNSVTower h

/-- Rule `C, NS => NM`. -/
theorem C_and_NS_imp_NM (hc : C) (h : NS) : NM :=
  OrdinalCombinatorics.ExistsSigmaCentredNSVTower.existsMartinNSVTower h (C_iff.mp hc)

/-- Rule `Co, NT => NS`. -/
theorem Co_and_NT_imp_NS (hc : Co) (h : NT) : NS :=
  (NSVTowers.existsSigmaCentredNSVTower_iff_of_martinsAxiom (Co_imp_MA1 hc)).mpr h

/-- Rule `Co, NT => NM`. -/
theorem Co_and_NT_imp_NM (hc : Co) (h : NT) : NM :=
  C_and_NS_imp_NM (Co_imp_C hc) (Co_and_NT_imp_NS hc h)

/-- Rule `NS => NT`. -/
theorem NS_imp_NT (h : NS) : NT :=
  OrdinalCombinatorics.existsNSVTower_of_existsSigmaCentredNSVTower h

/-- Rule `NS => DL`. -/
theorem NS_imp_DL (h : NS) : DL :=
  NSVTowers.clubDominatingContinuum_of_existsSigmaCentredNSVTower h

/-- Rule `BN => ~DL`. -/
theorem BN_imp_not_DL (h : BN) : ¬DL :=
  NSVTowers.not_clubDominatingContinuum_of_ch (BN_iff.mp h)

/-- Rule `Hu => ~PT`. -/
theorem Hu_imp_not_PT (h : Hu) : ¬SetTheory.UltrafilterTower := fun hT ↦
  (Hu_iff.mp h).ne' hT.boundingNumber_eq

/-- Rule `C2, NB => ~SU`. -/
theorem C2_and_NB_imp_not_SU (hc : C2) (h : NB) : ¬SU := fun ⟨_, hU, _, hP⟩ ↦
  h (existsTowerOfLength_of_ultrafilter hc hU hP)

/-! ### Principles of the Cohen, Laver and Miller models -/

/-- The two-column principle fails if `𝔟 = 𝔠`. -/
theorem BE_imp_not_CT (h : BE) : ¬CT :=
  CompactHausdorff.Cohen.not_hypothesis_of_boundingNumber_eq_continuum h

/-- Rule `NE => ~CT`. -/
theorem NE_imp_not_CT (h : NE) : ¬CT :=
  CompactHausdorff.Cohen.not_hypothesis_of_nullCoveringNumber_eq_continuum h

/-- Rule `CT => ~NE`. -/
theorem CT_imp_not_NE (h : CT) : ¬NE := fun hN ↦ NE_imp_not_CT hN h

/-- Rule `BN => SH`. Every family of sets of natural numbers has size at most `𝔠 = ℵ₁`. -/
theorem BN_imp_SH (h : BN) : SH := fun H _ hH ↦ by
  refine ⟨H, Set.Subset.rfl, (mk_set_le H).trans ?_, hH⟩
  rw [mk_set, mk_nat, two_power_aleph0, BN_iff.mp h]

/-- Under CH a free P-point has a decreasing base of length `ω₁` modulo finite sets. -/
theorem BN_imp_PT (h : BN) : SetTheory.UltrafilterTower := by
  have hc := Forcing.chIn_univ_iff.mpr (BN_iff.mp h)
  obtain ⟨U, hu⟩ := Forcing.exists_pPoint_of_ch hc
  exact Forcing.UltrafilterTowerIn.univ_iff.mp (hu.ultrafilterTowerIn hc le_rfl rfl hu.generates)

/-- An ultrafilter generated by an `ω₁`-tower witnesses Miller reaping. -/
theorem PT_imp_MR (h : SetTheory.UltrafilterTower) : MR :=
  SelectionPrinciples.millerReaping_iff.mpr
    (h.reapingNumber_le.antisymm aleph_one_le_reapingNumber)

/-- Rule `BN => MR`. -/
theorem BN_imp_MR (h : BN) : MR := PT_imp_MR (BN_imp_PT h)

/-- If `𝔡 ≤ ℵ₂` and Menger products are Menger, then `𝔯 < 𝔡` gives `𝔯 = ℵ₁`. -/
theorem D2_and_Mp_imp_MR (hd : dominatingNumber ≤ ℵ_ 2) (h : Mp) : MR := by
  have hr : reapingNumber < dominatingNumber :=
    lt_of_not_ge fun he ↦ dominatingNumber_le_reapingNumber_imp_not_Mp he h
  exact SelectionPrinciples.millerReaping_iff.mpr
    ((le_of_not_gt fun h' ↦ (aleph_two_le h').not_gt (hr.trans_le hd)).antisymm
      aleph_one_le_reapingNumber)

/-- Rule `C2, Mp => MR`. -/
theorem C2_and_Mp_imp_MR (hc : C2) (h : Mp) : MR :=
  D2_and_Mp_imp_MR (C2_imp_D2 hc) h

open MeasureTheory in
/-- Choosing a point outside each member of a cofinal family of null sets gives a non-null set. -/
theorem CN_imp_NU (h : CN) : NU := by
  obtain ⟨N, hN, hcof⟩ := h
  have hex (i) : ∃ x, x ∉ N i := by
    by_contra! he
    have h := hN i
    rw [eq_univ_of_forall he] at h
    simp at h
  choose x hx using hex
  have hpos : volume (range x) ≠ 0 := by
    intro hzero
    obtain ⟨i, hi⟩ := hcof _ hzero
    exact hx i (hi (mem_range_self i))
  have hu : nullUniformityNumber ≤ #(range x) := csInf_le' ⟨range x, hpos, rfl⟩
  exact le_antisymm (hu.trans (mk_range_le.trans_eq ConeSpaces.mk_omegaOne))
    aleph_one_le_nullUniformityNumber

/-- A selective `P`-point for families of size `ℵ₁` implies `ℵ₁ < 𝔟`. -/
theorem SU_imp_Hu (h : SU) : Hu := by
  obtain ⟨U, hU, hs, hP⟩ := h
  obtain ⟨F, hc, hf, hno⟩ := hs.exists_no_pseudointersection hU
  refine Hu_iff.mpr (lt_of_not_ge fun hb ↦ ?_)
  obtain ⟨P, hp, h⟩ := hP F (hc.trans hb) hf
  exact hno ⟨P, fun hfin ↦ U.compl_notMem_iff.mpr hp (hU hfin.compl_mem_cofinite),
    fun A hA ↦ almostSubset_iff.mpr (h A hA)⟩

/-- Rule `C => MG`. -/
theorem C_imp_MG (h : C) : MG :=
  SelectionPrinciples.millerGrouping_of_lt_towerNumber (C_iff.mp h)

/-! ### Prediction and countable spread -/

/-- Rule `UC => ~WS`. -/
theorem UC_imp_not_WS (h : UC) : ¬WS := fun hw ↦
  h (CoherentNormality.unpredictabilityPrinciple_of_weakDiamond hw)

/-- Rule `X => SR`. -/
theorem X_imp_SR (h : X) : SR := by
  intro Y _ _ _ _ _
  refine ⟨fun s hs ↦ ?_⟩
  have : DiscreteTopology s := hs.to_subtype
  by_contra hc
  have h1 : ℵ₁ ≤ #s :=
    aleph_one_le_iff.mpr (not_le.mp fun h ↦ hc (le_aleph0_iff_set_countable.mp h))
  exact (X_iff.mp h).not_ge ((power_le_power_left two_ne_zero h1).trans
    two_pow_mk_le_continuum_of_completelyNormalSpace)

end TopologyByExample.UniversePrinciple
