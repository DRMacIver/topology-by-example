/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Principles
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Translations
import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.OpenProblems.Resolved.FrontierMinedOtherPropertiesPart02
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.ConesNotSeparable
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PrincipleRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.OpenProblems.Resolved.UniverseRules
import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
import TopologyByExample.Theorems.Consolidated.PerfectNormalPart02

/-!
# Topological properties of universes: perfectly normal and hereditarily separable compacta

Rules with conclusion `L`, `N` or `K` or the negation of one of them: perfectly normal compacta are
separable (`L`), perfectly normal countably compact spaces are compact (`N`), and hereditarily
separable compacta are perfectly normal (`K`). The rules `L => O` and `LC => ~Co` follow at once
from rules for `L` and are here too. A theorem is named after its rule.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniverseProperty

open CardinalCharacteristics OpenProblems.Solutions UniversePrinciple

/-- Rule `ch => ~L`. -/
theorem ch_imp_not_L (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬L := fun hl ↦
  KunenChCorson.not_separableSpace (h := h)
    (hl _ inferInstance inferInstance inferInstance)

/-- Rule `BN => ~L`. -/
theorem BN_imp_not_L (h : BN) : ¬L := ch_imp_not_L (BN_iff.mp h)

/-- Rule `binary-souslin-tree => ~L`. -/
theorem SouslinTree_imp_not_L (h : SouslinTree) : ¬L := fun hl ↦
  SuslinDoubleArrow.Conditional.not_separableSpace (h := h)
    (hl _ SuslinDoubleArrow.Conditional.compactSpace SuslinDoubleArrow.Conditional.t2Space
      SuslinDoubleArrow.Conditional.perfectlyNormalSpace)

/-- Rule `L => O`. -/
theorem L_imp_O (h : L) : O := O_iff.mpr fun ht ↦ SouslinTree_imp_not_L ht h

/-- Rule `martins-axiom-aleph-one => L`. -/
theorem MA1_imp_L (h : MA1) : L := fun X _ _ _ _ ↦ by
  have := CompactHausdorff.maAlephOne_compact_t2_perfectlyNormal_hereditarilySeparable (X := X) h
  exact CompactHausdorff.hereditarilySeparable_separable

/-- Rule `Co => L`. -/
theorem Co_imp_L (h : Co) : L := MA1_imp_L (Co_imp_MA1 h)

/-- Rule `C => N`. -/
theorem C_imp_N (h : C) : N :=
  N_iff_catalogue.mpr (OpenProblems.UniverseRules.not_op4864_of_lt_towerNumber (C_iff.mp h))

/-- Rule `martins-axiom-aleph-one => N`. -/
theorem MA1_imp_N (h : MA1) : N := C_imp_N (Co_imp_C (MA1_imp_Co h))

/-- Rule `Co => N`. -/
theorem Co_imp_N (h : Co) : N := MA1_imp_N (Co_imp_MA1 h)

/-- Rule `diamond => ~N`. -/
theorem Dia_imp_not_N (h : Dia) : ¬N := fun hn ↦ N_iff_catalogue.mp hn
  (PerfectNormal.faithful4864.mp (PerfectNormal.diamond_witness (Forcing.diamondIn_univ_iff.mpr h)))

/-- Rule `martins-axiom-aleph-one => K`. -/
theorem MA1_imp_K (h : MA1) : K := (TopologicalAlternatives.of_maAlephOne h).2.2.2.1

/-- Rule `Co => K`. -/
theorem Co_imp_K (h : Co) : K := MA1_imp_K (Co_imp_MA1 h)

end TopologyByExample.UniverseProperty

namespace TopologyByExample.UniversePrinciple

open UniverseProperty

/-- Rule `LC => ~L`. -/
theorem LC_imp_not_L (h : LC) : ¬L := fun hl ↦ by
  obtain ⟨Y, _, hc, h2, hp, hs⟩ := ConeSpaces.LindelofCones.exists_not_separableSpace h
  exact hs (hl Y hc h2 hp)

/-- Rule `LC => ~Co`. -/
theorem LC_imp_not_Co (h : LC) : ¬Co := fun hc ↦ LC_imp_not_L h (Co_imp_L hc)

/-- Rule `CN => ~L`. -/
theorem CN_imp_not_L (h : CN) : ¬L := LC_imp_not_L (CN_imp_LC h)

end TopologyByExample.UniversePrinciple
