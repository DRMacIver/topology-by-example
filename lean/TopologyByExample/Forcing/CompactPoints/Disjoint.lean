/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Guess
public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.SplittingTrees.GuessBeside
import TopologyByExample.Forcing.Constructible.DiamondStat.Model

/-!
# Point guesses on one of countably many disjoint reaching sets

Keep the guessing sequences on the other sets available for independent choices
of iterands at limit stages.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration TrivialGluing StageReflect

/-- In a constructible ground model, reserve the reaching set numbered `i` for points. -/
theorem exists_disjoint_book (i : ℕ) :
    ∃ M : CTM.{u}, IsGround M.carrier false ∧ Satisfies M.carrier axL.{u} ∧
      ∃ U : ℕ → ZFSet.{u}, (∀ k j, k ≠ j → ∀ α ∈ U k, α ∉ U j) ∧
        (∀ k, U k ∈ M.carrier ∧ Reaching M.carrier (U k) ∧
          ∃ g ∈ M.carrier, IsGuessingSequence M.carrier g ∧
            ∀ α ∈ aleph2In M.carrier, α ∉ U k → ZFSet.pair α ∅ ∈ g) ∧
        ∃ B : Book M, ∀ α ∈ aleph2In M.carrier, α ∉ U i → ZFSet.pair α ∅ ∈ B.g := by
  obtain ⟨M, hL, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  have hd := diamondStatIn_of_satisfies_axL hL
  obtain ⟨U, disj, hu⟩ := exists_disjoint_guesses hd
  obtain ⟨F⟩ := exists_book M hd
  obtain ⟨g, hg, hgg, hG⟩ := (hu i).2.2
  exact ⟨M, ⟨hD, fun _ ↦ hGCH, fun h ↦ (Bool.false_ne_true h).elim⟩, hL,
    U, disj, hu, { F with g := g, g_mem := hg, guessing := hgg }, hG⟩

end TopologyByExample.Forcing.FarRelationRows
