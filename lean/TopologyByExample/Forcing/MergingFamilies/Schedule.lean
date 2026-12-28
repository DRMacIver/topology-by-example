/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Disjoint
public import TopologyByExample.Forcing.MergingFamilies.Filling
import TopologyByExample.Forcing.FilterLaver.StepFilled
import TopologyByExample.Forcing.JointProfiles.GroundChoice
import TopologyByExample.Forcing.ProperTreeAxiom.Kept
import TopologyByExample.Forcing.ProperTreeAxiom.Names

/-!
# Guessing compact points and pointed families

Use two of the disjoint reaching sets to guess compact points and the lists of
closed sets appearing in pointed families. The remaining sets are available
for other iterands, including Silver and Cohen forcing.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration TrivialGluing PartitionForcing

/-- A constructible ground model admits definable choices. -/
theorem hasDefinableChoice_of_axL {M : CTM.{u}} (hL : Satisfies M.carrier axL.{u}) :
    HasDefinableChoice M.carrier := by
  obtain ⟨Q, hQ, -⟩ := exists_trivial_poset M
  obtain ⟨G, hG, -⟩ := exists_generic M Q Q.one_mem_P
  exact extend_eq_of_trivial M Q hQ hG ▸ hasDefinableChoice_extend M Q hG hL

/-- On the reaching sets numbered `i` and `j`, arrange guesses for compact
points and for merging trees respectively. -/
theorem MergeTree.exists_books (i j : ℕ) :
    ∃ M : CTM.{u}, IsGround M.carrier false ∧ ∃ U : ℕ → ZFSet.{u},
      (∀ i j, i ≠ j → ∀ α ∈ U i, α ∉ U j) ∧ (∀ i, U i ∈ M.carrier ∧ Reaching M.carrier (U i)) ∧
      ∃ (B : FarRelationRows.Book M) (b : ZFSet.{u}) (I : Iterand M),
        (∀ α ∈ aleph2In M.carrier, α ∉ U i → ZFSet.pair α ∅ ∈ B.g) ∧
          GuessesAtClosedStages M.carrier b (U j) ∧ IsMerger I b := by
  obtain ⟨M, hM, hL, U, disj, hu, B, hG⟩ := FarRelationRows.exists_disjoint_book.{u} i
  obtain ⟨g', hg', hgg', hG'⟩ := (hu j).2.2
  obtain ⟨b, hb, -, hguess⟩ :=
    FilterLaver.Iteration.exists_stationary_book_on (hM.gch rfl) hg' hgg' hG'
  obtain ⟨I, hI⟩ := MergeTree.exists_isMerger (hasDefinableChoice_of_axL hL) hb
  exact ⟨M, hM, U, disj, fun k ↦ ⟨(hu k).1, (hu k).2.1⟩, B, b, I, hG, hguess, hI⟩

end TopologyByExample.Forcing
