/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ProperTreeAxiom.Consequences
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.ConvergentCompactaRule
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.MengerAlphaRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SeparationRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.SequentialCompactnessRules
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TightnessRules
import TopologyByExample.Theorems.FanGuessing.SouslinTree
import TopologyByExample.Theorems.OpenColouring.BoundingNumber
import TopologyByExample.Theorems.OpenColouring.ContinuumTowers
import TopologyByExample.Theorems.OpenColouring.Monotone
import TopologyByExample.Theorems.OpenColouring.SigmaCentred
import TopologyByExample.Theorems.OpenColouring.TowerNumber
import TopologyByExample.Theorems.TwoColumnCardinals

/-!
# Cardinal and tree arguments in the language of the topological properties

The two alternatives for the power of the first uncountable cardinal and for
the existence of a Souslin tree give several rules. State the conclusions with
the topological hypotheses so that the signs of the implications can be checked
directly, including when a negation changes sides.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.UniverseRules

open UniverseProperty UniversePrinciple

/-- Failure of `X` means that the power of `ℵ₁` is exactly the continuum. -/
theorem power_eq_of_not_X (h : ¬X) : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠 :=
  not_not.mp (mt not_two_pow_aleph_one_eq_imp_X h)

/-- An ordered counterexample to `O` yields a binary Souslin tree. -/
theorem tree_of_not_O (h : ¬O) : SouslinTree := not_not.mp (mt O_iff.mpr h)

/-- Failure of `BN` puts the continuum strictly above `ℵ₁`. -/
theorem large_of_not_BN (h : ¬BN) : ℵ₁ < (𝔠 : Cardinal.{0}) :=
  aleph_one_le_continuum.lt_of_ne' (mt BN_iff.mpr h)

/-- The continuum hypothesis precludes `Co`. -/
theorem BN_imp_not_Co (h : BN) : ¬Co := ch_imp_not_Co (BN_iff.mp h)

/-- At uncountable tower number equal to the continuum, `Pa` requires CH. -/
theorem TC_and_not_BN_imp_not_Pa (h : TC) (hn : ¬BN) : ¬Pa :=
  TC_and_not_ch_imp_not_Pa h (mt BN_iff.mpr hn)

/-- A large bounding number suffices to refute `Mp` when the continuum is `ℵ₂`. -/
theorem Hu_and_C2_imp_not_Mp (h : Hu) (hc : C2) : ¬Mp :=
  not_boundingNumber_eq_and_C2_imp_not_Mp (Hu_iff.mp h).ne' hc

/-- Large meagre covering suffices to refute `Mp` when the continuum is `ℵ₂`. -/
theorem R_and_C2_imp_not_Mp (h : R) (hc : C2) : ¬Mp :=
  not_meagreCoveringNumber_eq_and_C2_imp_not_Mp (R_iff.mp h).ne' hc

/-- Small splitting and small power give a counterexample to `T`. -/
theorem D_and_not_X_imp_not_T (h : D) (hx : ¬X) : ¬T :=
  splittingNumber_eq_and_two_pow_aleph_one_eq_imp_not_T (D_iff.mp h) (power_eq_of_not_X hx)

/-- The tower obstruction to countable tightness. -/
theorem NS_and_TC_and_not_BN_imp_not_J (hs : NS) (ht : TC) (hn : ¬BN) : ¬J :=
  NS_and_TC_and_not_ch_imp_not_J hs ht (mt BN_iff.mpr hn)

/-- The tree obstruction to hereditary paracompactness. -/
theorem not_O_and_TC_and_C2_imp_not_Hp (ho : ¬O) (ht : TC) (hc : C2) : ¬Hp :=
  SouslinTree_and_TC_and_C2_imp_not_Hp (tree_of_not_O ho) ht hc

/-- If the tower number is the continuum, `F` requires CH. -/
theorem TC_and_not_BN_imp_not_F (ht : TC) (hn : ¬BN) : ¬F :=
  TC_and_not_ch_imp_not_F ht (mt BN_iff.mpr hn)

/-- Open colouring at `ℵ₁` gives a large bounding number. -/
theorem O1_imp_Hu (h : O1) : Hu := Hu_iff.mpr (aleph_one_lt_boundingNumber_of_ocaAleph1 h)

/-- CH rules out open colouring at `ℵ₁`. -/
theorem BN_imp_not_O1 (h : BN) : ¬O1 := not_ocaAleph1_of_ch (BN_iff.mp h)

/-- Under open colouring, an NSV tower can be chosen σ-centred. -/
theorem O1_and_NT_imp_NS (h : O1) : NT → NS :=
  (NSVTowers.existsSigmaCentredNSVTower_iff_of_ocaAleph1 h).mpr

/-- Under Martin's axiom at `ℵ₁`, an NSV tower can be chosen σ-centred. -/
theorem MA1_and_NT_imp_NS (h : MA1) : NT → NS :=
  (NSVTowers.existsSigmaCentredNSVTower_iff_of_martinsAxiom h).mpr

/-- A large tower number and open colouring preclude NSV towers. -/
theorem C_and_O1_imp_not_NT (h : C) (ho : O1) : ¬NT :=
  NSVTowers.not_existsNSVTower_of_ocaAleph1 (C_iff.mp h) ho

/-- CH supplies an NSV tower. -/
theorem BN_imp_NT (h : BN) : NT := NSVTowers.existsNSVTower_of_ch (BN_iff.mp h)

/-- Under CH no such tower is σ-centred. -/
theorem BN_imp_not_NS (h : BN) : ¬NS :=
  NSVTowers.not_existsSigmaCentredNSVTower_of_ch (BN_iff.mp h)

/-- CH rules out the two-column hypothesis. -/
theorem BN_imp_not_CT (h : BN) : ¬CT := CompactHausdorff.Cohen.not_hypothesis_of_ch (BN_iff.mp h)

/-- The two-column hypothesis requires small power. -/
theorem X_imp_not_CT (h : X) : ¬CT :=
  CompactHausdorff.Cohen.not_hypothesis_of_continuum_lt_two_power_aleph_one (X_iff.mp h)

/-- The proper tree axiom supplies a binary Souslin tree. -/
theorem properTree_imp_not_O (h : SetTheory.ProperTreeAxiom) : ¬O :=
  SouslinTree_imp_not_O h.existsBinarySouslinTree

/-- The proper tree axiom gives a large tower number. -/
theorem properTree_imp_C (h : SetTheory.ProperTreeAxiom) : C :=
  C_iff.mpr h.aleph_one_lt_towerNumber

/-- A sequence-free system gives a counterexample to `I` outside CH. -/
theorem SN_and_not_BN_imp_not_I (h : IndependentSplitting.SequenceFreeNodes) (hb : ¬BN) : ¬I :=
  sequenceFreeNodes_imp_not_I h (large_of_not_BN hb)

/-- The independent splitting instance of the same obstruction. -/
theorem IS_and_not_BN_imp_not_I (h : IS) : ¬BN → ¬I :=
  SN_and_not_BN_imp_not_I (IS_imp_sequenceFreeNodes h)

end TopologyByExample.UniverseRules
