/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.ConesUniv
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.LaddersUniv
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.SlalomUniv
import TopologyByExample.Forcing.LindelofCones.Models
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Sentences for Lindelöf cones, slaloms and ladder uniformisation

Each of the three principles is expressed by a closed sentence of the language of set theory, both
in transitive models and in the universe of sets. The slalom property is consistent with the
nonexistence of Souslin trees, and it gives Lindelöf cones.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing

open TransitiveModel ConeSpaces SuslinLine

/-- One closed sentence expresses the slalom property in each transitive model and in the universe
of sets. -/
theorem exists_slalomProperty_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    (∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ SlalomPropertyIn M) ∧
      (Satisfies (Set.univ : Set ZFSet.{0}) φ ↔ SlalomProperty) := by
  obtain ⟨φ, h, hφ⟩ := SlalomPropertyIn.exists_sentence
  exact ⟨φ, h, hφ, (hφ Set.univ).trans slalomPropertyIn_univ_iff⟩

/-- One closed sentence expresses the principle of Lindelöf cones in each transitive model and in
the universe of sets. -/
theorem exists_lindelofCones_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    (∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ LindelofConesIn M) ∧
      (Satisfies (Set.univ : Set ZFSet.{0}) φ ↔ LindelofCones) := by
  obtain ⟨φ, h, hφ⟩ := LindelofConesIn.exists_sentence
  exact ⟨φ, h, hφ, (hφ Set.univ).trans lindelofConesIn_univ_iff⟩

/-- One closed sentence expresses ladder uniformisation in each transitive model and in the universe
of sets. -/
theorem exists_ladderUniformisation_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    (∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ LadderUniformisationIn M) ∧
      (Satisfies (Set.univ : Set ZFSet.{0}) φ ↔ LadderUniformisation) := by
  obtain ⟨φ, h, hφ⟩ := LadderUniformisationIn.exists_sentence
  exact ⟨φ, h, hφ, (hφ Set.univ).trans ladderUniformisationIn_univ_iff⟩

/-- The slalom property is consistent with the nonexistence of Souslin trees. -/
theorem slalomProperty_noSouslin_consistent :
    Nonempty (ConsistentWithZFC (SlalomProperty ∧ ¬ExistsBinarySouslinTree)) := by
  obtain ⟨φ, h, hφ, hu⟩ := exists_slalomProperty_sentence
  obtain ⟨N, hs, -, ht, -⟩ := BoundedQSet.exists_ctm_slalom_qSet_noSouslin.{0}
  have hN := (hφ N.carrier).2 hs
  exact ⟨ConsistentWithZFC.and ⟨φ, h, hu, N, hN⟩ binarySouslinTreeIndependentOfZFC.consistentNot
    ⟨N, hN, fun h ↦ ht (satisfies_existsBinarySouslinTreeSentence_iff.1 h)⟩⟩

assert_standard_axioms exists_slalomProperty_sentence
assert_standard_axioms exists_lindelofCones_sentence
assert_standard_axioms exists_ladderUniformisation_sentence
assert_standard_axioms slalomProperty_noSouslin_consistent

end TopologyByExample.Forcing
