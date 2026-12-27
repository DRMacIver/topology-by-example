/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.StrategicMenger
public import TopologyByExample.Spaces.MoreDeletionMarkov
public import TopologyByExample.Spaces.MoreDeletionLift

/-!
# Two moves of memory on countable deletions of σ-compact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample

open CoverGames Cardinal

namespace CountableDeletion

variable {X : Type} [TopologicalSpace X] [SigmaCompactSpace X]

/-- Play a 2-Markov game on each compact piece, starting one more
simulation on each turn. -/
theorem two_markov_sigma (hc : #X ≤ aleph 1) :
    Wins .point .fin .two (CountableDeletion X) := by
  let f (i : ℕ) (x : CountableDeletion ↥(compactCovering X i)) := mk (X := X) (out x).val
  refine SumMenger.finite_countable_images f ?_ ?_ ?_
  · intro i
    exact continuous_injective continuous_subtypeVal Subtype.val_injective
  · intro x
    obtain ⟨i, hi⟩ := exists_mem_compactCovering (out x)
    exact ⟨i, mk ⟨out x, hi⟩, rfl⟩
  intro i
  have : CompactSpace ↥(compactCovering X i) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering X i)
  exact two_markov ((mk_subtype_le _).trans hc)

end CountableDeletion

end TopologyByExample
