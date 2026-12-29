/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.PartitionTranslation
import TopologyByExample.Axioms.Independence.BinarySouslinTree
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Axioms.Independence.CardinalCharacteristics
import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Principles.BorelConjecture
import TopologyByExample.Forcing.Principles.Meagre
import TopologyByExample.Forcing.SequentialModels.QSetSentence
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.Theorems.BorelSequencesEquiv

/-!
# Interpreting a profile as thirteen topological assertions

The forcing results describe the same thirteen predicates in different models. In the
universe of sets they recover exactly the indicated topological statements. We separate
this interpretation from the existence of a model with given values.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.UniverseProperty

open Forcing

private theorem iff_neg_of_cases {p q : Prop} (yes : p → ¬q) (no : ¬p → q) : p ↔ ¬q :=
  ⟨yes, fun h ↦ Classical.byContradiction fun h' ↦ h (no h')⟩

/-- CH is the positive side of `BN`. -/
theorem ch_iff_BN : CHIn (Set.univ : Set ZFSet.{0}) ↔ BN :=
  chIn_univ_iff.trans BN_iff.symm

/-- Equality of the two powers is the negative side of `X`. -/
theorem power_iff_not_X : PowerAleph1EqContinuumIn (Set.univ : Set ZFSet.{0}) ↔ ¬X :=
  powerAleph1EqContinuumIn_univ_iff.trans
    (iff_neg_of_cases two_pow_aleph_one_eq_imp_not_X not_two_pow_aleph_one_eq_imp_X)

/-- A small splitting number gives precisely `D`. -/
theorem splitting_iff_D : SplittingNumberEqAleph1In (Set.univ : Set ZFSet.{0}) ↔ D :=
  splittingNumberEqAleph1In_univ_iff.trans D_iff.symm

/-- A small tower number gives precisely the failure of `C`. -/
theorem tower_iff_not_C : TowerNumberEqAleph1In (Set.univ : Set ZFSet.{0}) ↔ ¬C :=
  towerNumberEqAleph1In_univ_iff.trans
    (iff_neg_of_cases towerNumber_eq_imp_not_C not_towerNumber_eq_imp_C)

/-- A small bounding number gives precisely the failure of `Hu`. -/
theorem bounding_iff_not_Hu : BoundingNumberEqAleph1In (Set.univ : Set ZFSet.{0}) ↔ ¬Hu :=
  boundingNumberEqAleph1In_univ_iff.trans
    (iff_neg_of_cases boundingNumber_eq_imp_not_Hu not_boundingNumber_eq_imp_Hu)

/-- A small dominating number gives precisely the failure of `Me`. -/
theorem dominating_iff_not_Me : DominatingNumberEqAleph1In (Set.univ : Set ZFSet.{0}) ↔ ¬Me :=
  dominatingNumberEqAleph1In_univ_iff.trans
    (iff_neg_of_cases dominatingNumber_eq_imp_not_Me not_dominatingNumber_eq_imp_Me)

/-- A small covering number for category gives precisely the failure of `R`. -/
theorem covering_iff_not_R : MeagreCoveringEqAleph1In (Set.univ : Set ZFSet.{0}) ↔ ¬R :=
  meagreCoveringEqAleph1In_univ_iff.trans
    (iff_neg_of_cases meagreCoveringNumber_eq_imp_not_R not_meagreCoveringNumber_eq_imp_R)

/-- A small uniformity number for category gives precisely the failure of `M`. -/
theorem uniformity_iff_not_M : MeagreUniformityEqAleph1In (Set.univ : Set ZFSet.{0}) ↔ ¬M :=
  meagreUniformityEqAleph1In_univ_iff.trans
    (iff_neg_of_cases meagreUniformityNumber_eq_imp_not_M not_meagreUniformityNumber_eq_imp_M)

/-- An uncountable Q-set gives precisely the failure of `E`. -/
theorem qSet_iff_not_E : ExistsQSetIn (Set.univ : Set ZFSet.{0}) ↔ ¬E :=
  existsQSetIn_univ_iff.trans (not_not.symm.trans (not_congr E_iff.symm))

/-- The internal form of Borel's conjecture expresses `Z`. -/
theorem borel_iff_Z : BorelIn (Set.univ : Set ZFSet.{0}) ↔ Z :=
  BorelIn.univ_iff.trans (SelectionPrinciples.borelSequences_iff_borelConjecture.trans Z_iff.symm)

/-- The internal form of Martin's axiom at `ℵ₁` expresses `Co`. -/
theorem martin_iff_Co : MartinAxiomAleph1In (Set.univ : Set ZFSet.{0}) ↔ Co :=
  martinAxiomAleph1In_univ_iff.trans ⟨MA1_imp_Co, Co_imp_MA1⟩

/-- A binary Souslin tree gives precisely the failure of `O`. -/
theorem tree_iff_not_O : ExistsBinarySouslinTreeIn (Set.univ : Set ZFSet.{0}) ↔ ¬O :=
  existsBinarySouslinTreeIn_univ_iff.trans (not_not.symm.trans (not_congr O_iff.symm))

/-- The profile of the universe, in terms of the original topological properties. -/
theorem holds_univ_iff (v : UniverseProfile) :
    v.Holds (Set.univ : Set ZFSet.{0}) ↔
      (v.ch ↔ BN) ∧ (v.largePower ↔ X) ∧ (v.smallSplitting ↔ D) ∧
      (v.largeTower ↔ C) ∧ (v.largeBounding ↔ Hu) ∧ (v.largeDominating ↔ Me) ∧
      (v.largeCovering ↔ R) ∧ (v.largeUniformity ↔ M) ∧ (v.noQSet ↔ E) ∧
      (v.borel ↔ Z) ∧ (v.martin ↔ Co) ∧ (v.souslinHypothesis ↔ O) ∧ (v.closedPartition ↔ Pa) := by
  rw [← ch_iff_BN, ← splitting_iff_D, ← borel_iff_Z, ← martin_iff_Co, Pa_iff_closedPartitionIn]
  have neg {p q : Prop} (h : p ↔ ¬q) : ¬p ↔ q := (not_congr h).trans not_not
  rw [← neg power_iff_not_X, ← neg tower_iff_not_C, ← neg bounding_iff_not_Hu,
    ← neg dominating_iff_not_Me, ← neg covering_iff_not_R, ← neg uniformity_iff_not_M,
    ← neg qSet_iff_not_E, ← neg tree_iff_not_O]
  constructor <;> rintro ⟨a, b, c, d, e, f, g, h, i, j, k, l, m⟩ <;>
    exact ⟨a, b, c, d, e, f, g, h, i, j, k, l, m⟩

assert_standard_axioms holds_univ_iff

end TopologyByExample.UniverseProperty
