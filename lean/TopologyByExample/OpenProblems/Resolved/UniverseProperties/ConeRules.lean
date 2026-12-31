/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.CardinalRules
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Localization
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Uniformisation
public import TopologyByExample.Theorems.BoundedLocalization.OneBound
import TopologyByExample.Forcing.PartitionLocalization.StrongMeasureZeroLocalized
import TopologyByExample.OpenProblems.Resolved.CoherentNormality.UnpredictableHp
import TopologyByExample.OpenProblems.Resolved.CoherentNormality.UnpredictableRules
import TopologyByExample.OpenProblems.Resolved.InternalForms.NullCofinality
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.NontrivialRemainders
import TopologyByExample.Theorems.BoundedLocalization.OneBoundCardinals

/-!
# Rules from cone spaces and localisation

Several different hypotheses on clopen families give the same Corson compactum
obstruction in the presence of an uncountable Q-set. A single application of
the equivalences for `Hp` and `E` suffices for all of them.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseRules

open UniverseProperty UniversePrinciple ConeSpaces

/-- Strong Lindelöf cones and an uncountable Q-set refute `Hp`. -/
theorem LP_and_not_E_imp_not_Hp (h : StrongLindelofCones) (he : ¬E) : ¬Hp :=
  fun hp ↦ Hp_iff_catalogue.mp hp (h.exists_corsonCompactum (not_not.mp (mt E_iff.mpr he)))

/-- A large bounding number makes the cones strong. -/
theorem LC_and_Hu_imp_LP (h : LC) (hb : Hu) : StrongLindelofCones :=
  LindelofCones.strong h (Hu_iff.mp hb)

/-- The same obstruction from Lindelöf cones and a large bounding number. -/
theorem LC_and_Hu_and_not_E_imp_not_Hp (h : LC) (hb : Hu) : ¬E → ¬Hp :=
  LP_and_not_E_imp_not_Hp (LC_and_Hu_imp_LP h hb)

/-- The obstruction from small null cofinality. -/
theorem CN_and_not_E_imp_not_Hp (h : CN) : ¬E → ¬Hp :=
  LP_and_not_E_imp_not_Hp (NullCofinalityAlephOne.strongLindelofCones h)

/-- The obstruction from slaloms. -/
theorem SP_and_not_E_imp_not_Hp (h : SlalomProperty) : ¬E → ¬Hp :=
  LP_and_not_E_imp_not_Hp h.strongLindelofCones

/-- In the presence of ladder uniformisation, Lindelöf cones alone suffice. -/
theorem UL_and_LC_imp_not_Hp (h : LadderUniformisation) (hl : LC) : ¬Hp :=
  fun hp ↦ Hp_iff_catalogue.mp hp (h.exists_corsonCompactum hl)

/-- Failure of `O` provides strong Lindelöf cones. -/
theorem not_O_imp_LP (h : ¬O) : StrongLindelofCones :=
  strongLindelofCones_of_souslinTree (tree_of_not_O h)

/-- A slalom family gives small null cofinality. -/
theorem SP_imp_CN : SlalomProperty → CN := slalomProperty_iff_nullCofinalityAlephOne.mp

/-- Localisation together with small domination gives a slalom family. -/
theorem BL_and_not_Me_imp_SP (h : SetTheory.BoundedLocalization) (hd : ¬Me) : SlalomProperty :=
  slalomProperty_of_boundedLocalization h (not_not.mp (mt not_dominatingNumber_eq_imp_Me hd))

/-- CH suffices for bounded localisation. -/
theorem BN_imp_BL (h : BN) : SetTheory.BoundedLocalization :=
  SetTheory.boundedLocalization_of_ch (BN_iff.mp h)

/-- CH suffices for localisation below one bound. -/
theorem BN_imp_LB (h : BN) : SetTheory.OneBoundLocalization := (BN_imp_BL h).oneBoundLocalization

/-- Localisation below one bound gives small meagre covering. -/
theorem LB_imp_not_R (h : SetTheory.OneBoundLocalization) : ¬R :=
  meagreCoveringNumber_eq_imp_not_R h.meagreCoveringNumber_eq

/-- If null covering equals the continuum, localisation below one bound gives CH. -/
theorem LB_and_NE_imp_BN (h : SetTheory.OneBoundLocalization) (hn : NE) : BN :=
  BN_iff.mpr (h.continuum_eq hn)

/-- Localisation below one bound gives a nontrivial homeomorphism of the remainder. -/
theorem LB_imp_not_Tr (h : SetTheory.OneBoundLocalization) : ¬Tr := fun ht ↦ by
  obtain ⟨g, hg⟩ :=
    OpenProblems.Solutions.RemainderSlaloms.exists_not_isTrivial_of_oneBoundLocalization h
  exact hg (ht g)

/-- Bounded localisation suffices for the same conclusion. -/
theorem BL_imp_not_Tr (h : SetTheory.BoundedLocalization) : ¬Tr :=
  LB_imp_not_Tr h.oneBoundLocalization

/-- Unpredictability gives hereditary paracompactness. -/
theorem not_UC_imp_Hp (h : ¬UC) : Hp :=
  CoherentNormality.UnpredictabilityPrinciple.hp (not_not.mp h)

/-- Unpredictability precludes uncountable Q-sets. -/
theorem not_UC_imp_E (h : ¬UC) : E :=
  CoherentNormality.UnpredictabilityPrinciple.e (not_not.mp h)

end TopologyByExample.UniverseRules
