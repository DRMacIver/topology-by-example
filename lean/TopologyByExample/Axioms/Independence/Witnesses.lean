/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.Cichon
public import TopologyByExample.Forcing.Certificates.Sentence

/-!
# Statements witnessed by one model

A certificate for a conjunction needs one countable transitive model for all its members. For each
statement about cardinal arithmetic, a cardinal characteristic or Souslin trees we show that a
model with the corresponding property is a model for a certificate of the statement. Such facts
about the same model are combined by `CTM.Witnesses.and`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.CTM.Witnesses

open CardinalCharacteristics SetTheory
open scoped Cardinal

variable {M : CTM.{0}}

theorem arithmetic (hc : ContinuumEqAleph2In M.carrier) (hp : PowerAleph1EqContinuumIn M.carrier) :
    M.Witnesses ((𝔠 : Cardinal.{0}) = Cardinal.aleph 2 ∧ (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) :=
  .and ⟨continuumEqAleph2IndependentOfZFC.toConsistentWithZFC,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩
    ⟨powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC,
      satisfies_powerAleph1EqContinuumSentence_iff.mpr hp⟩

theorem tower_eq (h : TowerNumberEqAleph1In M.carrier) : M.Witnesses (towerNumber = ℵ₁) :=
  ⟨towerNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
    satisfies_towerNumberEqAleph1Sentence_iff.mpr h⟩

theorem splitting_eq (h : SplittingNumberEqAleph1In M.carrier) :
    M.Witnesses (splittingNumber = ℵ₁) :=
  ⟨splittingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
    satisfies_splittingNumberEqAleph1Sentence_iff.mpr h⟩

theorem splitting_ne (h : ¬ SplittingNumberEqAleph1In M.carrier) :
    M.Witnesses (splittingNumber ≠ ℵ₁) :=
  ⟨splittingNumberEqAleph1IndependentOfZFC.consistentNot,
    mt satisfies_splittingNumberEqAleph1Sentence_iff.mp h⟩

theorem bounding_eq (h : BoundingNumberEqAleph1In M.carrier) :
    M.Witnesses (boundingNumber = ℵ₁) :=
  ⟨boundingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
    satisfies_boundingNumberEqAleph1Sentence_iff.mpr h⟩

theorem bounding_ne (h : ¬ BoundingNumberEqAleph1In M.carrier) :
    M.Witnesses (boundingNumber ≠ ℵ₁) :=
  ⟨boundingNumberEqAleph1IndependentOfZFC.consistentNot,
    mt satisfies_boundingNumberEqAleph1Sentence_iff.mp h⟩

theorem dominating_eq (h : DominatingNumberEqAleph1In M.carrier) :
    M.Witnesses (dominatingNumber = ℵ₁) :=
  ⟨dominatingNumberEqAleph1IndependentOfZFC.toConsistentWithZFC,
    satisfies_dominatingNumberEqAleph1Sentence_iff.mpr h⟩

theorem dominating_ne (h : ¬ DominatingNumberEqAleph1In M.carrier) :
    M.Witnesses (dominatingNumber ≠ ℵ₁) :=
  ⟨dominatingNumberEqAleph1IndependentOfZFC.consistentNot,
    mt satisfies_dominatingNumberEqAleph1Sentence_iff.mp h⟩

theorem covering_eq (h : MeagreCoveringEqAleph1In M.carrier) :
    M.Witnesses (meagreCoveringNumber = ℵ₁) :=
  ⟨meagreCoveringEqAleph1IndependentOfZFC.toConsistentWithZFC,
    (meagreCoveringEqAleph1Sentence_iff _).mpr h⟩

theorem covering_ne (h : ¬ MeagreCoveringEqAleph1In M.carrier) :
    M.Witnesses (meagreCoveringNumber ≠ ℵ₁) :=
  ⟨meagreCoveringEqAleph1IndependentOfZFC.consistentNot,
    mt (meagreCoveringEqAleph1Sentence_iff _).mp h⟩

theorem uniformity_eq (h : MeagreUniformityEqAleph1In M.carrier) :
    M.Witnesses (meagreUniformityNumber = ℵ₁) :=
  ⟨meagreUniformityEqAleph1IndependentOfZFC.toConsistentWithZFC,
    satisfies_meagreUniformityEqAleph1Sentence_iff.mpr h⟩

theorem uniformity_ne (h : ¬ MeagreUniformityEqAleph1In M.carrier) :
    M.Witnesses (meagreUniformityNumber ≠ ℵ₁) :=
  ⟨meagreUniformityEqAleph1IndependentOfZFC.consistentNot,
    mt satisfies_meagreUniformityEqAleph1Sentence_iff.mp h⟩

theorem souslinTree (h : ExistsBinarySouslinTreeIn M.carrier) :
    M.Witnesses SuslinLine.ExistsBinarySouslinTree :=
  ⟨binarySouslinTreeIndependentOfZFC.toConsistentWithZFC,
    satisfies_existsBinarySouslinTreeSentence_iff.mpr h⟩

theorem noSouslinTree (h : ¬ ExistsBinarySouslinTreeIn M.carrier) :
    M.Witnesses (¬ SuslinLine.ExistsBinarySouslinTree) :=
  ⟨binarySouslinTreeIndependentOfZFC.consistentNot,
    mt satisfies_existsBinarySouslinTreeSentence_iff.mp h⟩

end TopologyByExample.Forcing.CTM.Witnesses
