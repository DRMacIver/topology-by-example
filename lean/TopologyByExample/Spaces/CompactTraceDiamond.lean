/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceTests

/-!
# A pseudocompact space with countable extent and a Gδ diagonal

Diamond supplies the labelled patches and implies CH, which suffices
for the simultaneous hitting assignment on their compact-open base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces

open Set Topology TopologicalSpace Filter Cardinal OrdinalPatches

/-- The ordinal extension with both the label and ladder properties. -/
def diamond (hd : OrdinalCombinatorics.Diamond) : OrdinalData :=
  OrdinalData.full (chosen hd) hd.continuum_hypothesis

theorem diamond_hits (hd : OrdinalCombinatorics.Diamond) : (diamond hd).Hitting :=
  OrdinalData.full_hits _ _

theorem diamond_catches (hd : OrdinalCombinatorics.Diamond) :
    (diamond hd).patches.Catches :=
  (chosen hd).catches_of_ladders (chosen_ladders hd)

theorem diamond_labelled (hd : OrdinalCombinatorics.Diamond) :
    (diamond hd).patches.Labelled := chosen_labelled hd

theorem diamond_example (hd : OrdinalCombinatorics.Diamond) :
    ∃ M : OrdinalData, T35Space M.Space ∧ PseudocompactSpace M.Space ∧ ¬CompactSpace M.Space ∧
      (∀ S : Set M.Space, ¬S.Countable → ∃ x, AccPt x (𝓟 S)) ∧ IsGδ (diagonal M.Space) := by
  let M := diamond hd
  have := M.clopen_basis
  exact ⟨M, inferInstance, M.pseudocompact_iff.mpr (diamond_hits hd), M.noncompact,
    M.extent_iff.mpr (diamond_catches hd), M.diagonal_iff.mpr (diamond_labelled hd)⟩

end TopologyByExample.CompactTraces
