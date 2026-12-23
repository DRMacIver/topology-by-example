/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Rules
import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.Axioms.Independence.DiamondStat
import TopologyByExample.Axioms.PFAConsequences
import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
import TopologyByExample.Theorems.MillerCardinals
import TopologyByExample.Theorems.UniverseProperties.MengerProducts

/-!
# Topological properties of universes: rules for the principles

The rules of `notes/forcing/universe-principles.yaml` that are not marked `paper`, as theorems
about the propositions of `UniversePrinciple` and `UniverseProperty`. A theorem is named after its
rule: `TC_and_not_BN_imp_C` is the rule `TC, ~BN => C`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics SelectionPrinciples UniverseProperty

/-- Rule `DS => Dia`. -/
theorem DS_imp_Dia (h : DS) : Dia := Forcing.diamondIn_univ_iff.mp
  (Forcing.diamondStatIn_implies_diamondIn (Forcing.diamondStatIn_univ_iff.mpr h))

/-- Rule `Dia => BN`. -/
theorem Dia_imp_BN (h : Dia) : BN :=
  BN_iff.mpr (OrdinalCombinatorics.Diamond.continuum_hypothesis h)

/-- Rule `Dia => ~O`. -/
theorem Dia_imp_not_O (h : Dia) : ¬O :=
  SouslinTree_imp_not_O (SetTheory.existsBinarySouslinTree_of_diamond h)

/-- Rule `BN => TC`. -/
theorem BN_imp_TC (h : BN) : TC := TopologyByExample.towerNumber_le_continuum.antisymm
  ((BN_iff.mp h).trans_le aleph_one_le_towerNumber)

/-- Rule `BN => ~C2`. -/
theorem BN_imp_not_C2 (h : BN) : ¬C2 := fun hc ↦
  (aleph_lt_aleph.mpr one_lt_two).ne ((BN_iff.mp h).symm.trans hc)

/-- Rule `C2, C => TC`. -/
theorem C2_and_C_imp_TC (hc : C2) (h : C) : TC := by
  refine TopologyByExample.towerNumber_le_continuum.antisymm (hc.trans_le ?_)
  rw [← one_add_one_eq_two, ← succ_aleph]
  exact Order.succ_le_of_lt (C_iff.mp h)

/-- Rule `TC, ~BN => C`. -/
theorem TC_and_not_BN_imp_C (h : TC) (hb : ¬BN) : C :=
  not_towerNumber_eq_imp_C fun ht ↦ hb (BN_iff.mpr (h.symm.trans ht))

/-- Rule `PF => OC`. -/
theorem PF_imp_OC (h : PF) : OC := SetTheory.oca_of_pfa h

/-- `PF` implies `MA1`. -/
theorem PF_imp_MA1 (h : PF) : MA1 := SetTheory.martinsAxiomKappa_alephOne_of_pfa h

/-- Rule `PF => Co`. -/
theorem PF_imp_Co (h : PF) : Co := MA1_imp_Co (PF_imp_MA1 h)

/-- Rule `PF => ~NT`. -/
theorem PF_imp_not_NT (h : PF) : ¬NT := SetTheory.not_existsNSVTower_of_pfa h

/-- Rule `OC => O1`. -/
theorem OC_imp_O1 (h : OC) : O1 := SetTheory.ocaAleph1_of_oca h

/-- Rule `O1 => J`. -/
theorem O1_imp_J (h : O1) : J := separableCompletelyNormalTightness_of_ocaAlephOne h

/-- Rule `NS => NT`. -/
theorem NS_imp_NT (h : NS) : NT :=
  OrdinalCombinatorics.existsNSVTower_of_existsSigmaCentredNSVTower h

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

/-- Rule `BN => MR`. -/
theorem BN_imp_MR (h : BN) : MR :=
  millerReaping_iff.mpr (reapingNumber_eq_aleph_one_of_ch (BN_iff.mp h))

/-- Rule `BN => SH`. Every family of sets of natural numbers has size at most `𝔠 = ℵ₁`. -/
theorem BN_imp_SH (h : BN) : SH := fun H _ hH ↦ by
  refine ⟨H, Set.Subset.rfl, (mk_set_le H).trans ?_, hH⟩
  rw [mk_set, mk_nat, two_power_aleph0, BN_iff.mp h]

end TopologyByExample.UniversePrinciple
