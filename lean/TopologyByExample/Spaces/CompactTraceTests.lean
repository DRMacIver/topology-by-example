/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactTraceProfile
public import TopologyByExample.Spaces.CompactTraceDiagonal
public import TopologyByExample.Spaces.OrdinalPatchConverses
public import TopologyByExample.Theorems.RegularDiagonalSubmetric

/-!
# Compactness and diagonal tests on ordinal trace extensions

Hitting gives pseudocompactness. Countable compactness needs the
ordinary ordinal topology as well. The diagonal and extent depend only
on the ordinal part. The regular diagonal test excludes all hitting cases.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactTraces.OrdinalData

open Set Topology TopologicalSpace Filter Cardinal OrdinalPatches

variable (M : OrdinalData)

theorem pseudocompact_iff : PseudocompactSpace M.Space ↔ M.Hitting :=
  MooreTraces.Data.pseudocompact_iff_hits M.compact_basic

theorem countably_compact_iff :
    CountablyCompactSpace M.Space ↔ M.patches.Ordinary ∧ M.Hitting :=
  (M.data.countably_compact_iff_hits M.compact_basic).trans
    (and_congr_left' M.patches.countably_compact_iff)

theorem extent_iff : (∀ S : Set M.Space, ¬S.Countable → ∃ p, AccPt p (𝓟 S)) ↔
    M.patches.Catches :=
  M.data.extent_iff.trans M.patches.extent_iff

theorem diagonal_iff : IsGδ (diagonal M.Space) ↔ M.patches.Labelled :=
  M.data.diagonal_iff.trans M.patches.labelled_iff

theorem not_regular_diagonal (h : M.Hitting) :
    ¬∃ U : ℕ → Set (M.Space × M.Space), (∀ n, IsOpen (U n) ∧ diagonal M.Space ⊆ U n) ∧
      (⋂ n, closure (U n)) = diagonal M.Space := by
  have := M.clopen_basis
  have := M.pseudocompact_iff.mpr h
  exact fun he ↦ M.noncompact (RegularDiagonals.compact_of_pseudocompact he)

theorem not_submetrizable (h : M.Hitting) : ¬SubmetrizableSpace M.Space :=
  fun _ ↦ M.not_regular_diagonal h RegularDiagonals.of_submetrizable

theorem not_countably_compact (ho : ¬M.patches.Ordinary) :
    ¬CountablyCompactSpace M.Space := fun he ↦ ho (M.countably_compact_iff.mp he).1

theorem not_normal (h : M.Hitting) (ho : ¬M.patches.Ordinary) : ¬NormalSpace M.Space := by
  have := M.clopen_basis
  have := M.pseudocompact_iff.mpr h
  exact fun _ ↦ M.not_countably_compact ho
    (countablyCompactSpace_of_limitPointCompact
      limitPointCompact_of_normalSpace_of_pseudocompactSpace)

theorem not_countably_paracompact (h : M.Hitting) (ho : ¬M.patches.Ordinary) :
    ¬CountablyParacompactSpace M.Space := by
  have := M.clopen_basis
  have := M.pseudocompact_iff.mpr h
  exact fun _ ↦ M.not_countably_compact ho
    countablyCompactSpace_of_pseudocompact_of_countablyParacompact

end TopologyByExample.CompactTraces.OrdinalData
