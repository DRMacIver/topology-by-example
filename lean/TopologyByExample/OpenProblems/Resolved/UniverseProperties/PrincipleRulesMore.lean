/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.InternalForms.MartinTower
public import TopologyByExample.Forcing.InternalForms.TowerTree
public import TopologyByExample.Forcing.TreeNormality.Unpredictable
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Null
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MoreRules
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TopologicalPrinciples
import TopologyByExample.OpenProblems.Resolved.InternalForms.NullCofinality
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MillerRules
import TopologyByExample.Theorems.OpenColouring.SigmaCentred
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.ConesNotSeparable
import TopologyByExample.Theorems.UniverseProperties.MartinTowerNormal
import TopologyByExample.Theorems.UniverseProperties.SlalomBounds
import TopologyByExample.Theorems.UniverseProperties.StationaryPrediction
import TopologyByExample.Theorems.UniverseProperties.TowerTreeFamily

/-!
# Topological properties of universes: rules for combinatorial principles

Rules of the lists in `notes/forcing/universe-principles/`, as theorems about the propositions of
`UniverseProperty` and `UniversePrinciple`. A theorem is named after its rule: `C_and_NS_imp_NM` is
the rule `C, NS => NM`. The principles `TF`, `TT`, `NM`, `UC`, `CN` and `LC` are defined here.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniversePrinciple

open CardinalCharacteristics UniverseProperty

/-! ### The principles -/

/-- `TF`: there is a large tower family. -/
@[expose] def TF : Prop := LargeTowerFamily

/-- `TT`: there is a tower tree with more than `𝔠` branches. -/
@[expose] def TT : Prop := ExistsTowerTree

/-- `NM`: there is a tower of Nyikos, Soukup and Veličković whose posets are `σ`-centred and
satisfy, after restriction to given sets of triples, Martin's axiom for `ℵ₁` dense sets. -/
@[expose] def NM : Prop := OrdinalCombinatorics.ExistsMartinNSVTower

/-- `UC`: some relation can be predicted on a stationary set, the negation of the unpredictability
principle. -/
@[expose] def UC : Prop := ¬CoherentNormality.UnpredictabilityPrinciple

/-- `CN`: `cof(𝒩) = ℵ₁`. -/
@[expose] def CN : Prop := ConeSpaces.NullCofinalityAlephOne

/-- `LC`: there is a space of Lindelöf cones. -/
@[expose] def LC : Prop := ConeSpaces.LindelofCones

/-! ### Towers -/

/-- Rule `TT => TF`. -/
theorem TT_imp_TF (h : TT) : TF := ExistsTowerTree.largeTowerFamily h

/-- Rule `TT => ~V`. -/
theorem TT_imp_not_V (h : TT) : ¬V := TF_imp_not_V (TT_imp_TF h)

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

/-! ### The Miller principles -/

/-- Rule `Co, C2 => ~MB`. -/
theorem Co_and_C2_imp_not_MB (hc : Co) (h : C2) : ¬MB :=
  C2_and_MA1_imp_not_MB h (Co_imp_MA1 hc)

/-! ### Prediction -/

/-- Rule `UC => ~WS`. -/
theorem UC_imp_not_WS (h : UC) : ¬WS := fun hw ↦
  h (CoherentNormality.unpredictabilityPrinciple_of_weakDiamond hw)

/-! ### The cofinality of the null ideal -/

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := ConeSpaces.mk_omegaOne

/-- Rule `BN => CN`. -/
theorem BN_imp_CN (h : BN) : CN :=
  ConeSpaces.slalomProperty_iff_nullCofinalityAlephOne.mp
    (exists_slaloms_of_ch (BN_iff.mp h) mk_omegaOne)

/-- Rule `CN => LC`. -/
theorem CN_imp_LC (h : CN) : LC :=
  (ConeSpaces.NullCofinalityAlephOne.slalomProperty h).strongLindelofCones.lindelofCones

/-- Rule `LC => ~L`. -/
theorem LC_imp_not_L (h : LC) : ¬L := fun hl ↦ by
  obtain ⟨Y, _, hc, h2, hp, hs⟩ := ConeSpaces.LindelofCones.exists_not_separableSpace h
  exact hs (hl Y hc h2 hp)

/-- Rule `LC => ~Co`. -/
theorem LC_imp_not_Co (h : LC) : ¬Co := fun hc ↦ LC_imp_not_L h (Co_imp_L hc)

/-- Rule `CN => ~L`. -/
theorem CN_imp_not_L (h : CN) : ¬L := LC_imp_not_L (CN_imp_LC h)

/-- Rule `CN => ~M`. -/
theorem CN_imp_not_M (h : CN) : ¬M := fun hm ↦ by
  obtain ⟨S, hS, hf⟩ := ConeSpaces.NullCofinalityAlephOne.slalomProperty h
  exact (M_iff.mp hm).not_ge ((meagreUniformityNumber_le_of_slaloms
    (mk_omegaOne ▸ aleph0_le_aleph 1) hS hf).trans mk_omegaOne.le)

/-- Rule `CN => ~Me`. -/
theorem CN_imp_not_Me (h : CN) : ¬Me := fun hm ↦ by
  obtain ⟨S, -, hf⟩ := ConeSpaces.NullCofinalityAlephOne.slalomProperty h
  exact (Me_iff.mp hm).not_ge ((dominatingNumber_le_of_slaloms hf).trans mk_omegaOne.le)

end TopologyByExample.UniversePrinciple
