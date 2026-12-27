/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerCentred
public import TopologyByExample.Spaces.GammaTowerProfile
public import TopologyByExample.Spaces.GammaTowerRecover
public import TopologyByExample.Spaces.GammaTowerRothberger
public import TopologyByExample.Spaces.GammaTowerSpread

/-!
# Examples and tests for chain spaces

The witnesses distinguish the successor subspace from complete
normality, and hitting from realisability by a least-length tower.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers

open Set Cardinal CardinalCharacteristics


namespace Chain

variable (C : Chain)

theorem normal_of_splits (h : C.Splits) : NormalSpace C.increments.Space :=
  C.psi_normal (C.completelyNormal_of_splits h)

theorem not_splits (h : ¬NormalSpace C.increments.Space) : ¬ C.Splits :=
  fun hs ↦ h (C.normal_of_splits hs)

theorem compact_iff_least (h : C.Realisable) : CountablyCompactSpace C.Space ↔ 𝔱 = ℵ₁ := by
  rw [C.countably_compact]
  exact ⟨C.least_of_hits, fun ht ↦ (C.realise_iff.mp h).resolve_left (not_not.mpr ht)⟩

theorem not_completely_normal (h : ¬C.Splits) : ¬CompletelyNormalSpace C.Space :=
  fun hn ↦ h (C.splits_of_completelyNormal hn)

theorem not_countably_compact (h : ¬C.Hits) : ¬ CountablyCompactSpace C.Space :=
  fun he ↦ h (C.countably_compact.mp he)

theorem not_pseudocompact (h : ¬C.Hits) : ¬ PseudocompactSpace C.Space :=
  fun he ↦ h (C.pseudocompact.mp he)

end Chain

theorem split_unseparated (h : LargeQ) : ¬(splitExample h).Splits :=
  fun he ↦ split_not_completelyNormal h ((splitExample h).completelyNormal_of_splits he)

/-- The canonical chain stretched along branches of an uncountable Q-set. -/
def stretched (h : LargeQ) := canonical.stretch (decodable h).choose

theorem stretched_normal (h : LargeQ) : NormalSpace (stretched h).increments.Space :=
  canonical.stretch_normal (decodable h).choose_spec

theorem stretched_realisable (h : LargeQ) : (stretched h).Realisable := by
  rw [Chain.realise_iff, stretched, Chain.stretch_hits, canonical_hits]
  exact ne_or_eq _ _

theorem bounds (h : boundingNumber ≠ ℵ₁) : ∃ F, canonical.Gaps F :=
  canonical.gaps_of_bounding (lt_of_le_of_ne aleph_one_le_boundingNumber h.symm)

/-- The coloured gap construction applied to the canonical chain. -/
def boundedExample (h : boundingNumber ≠ ℵ₁) :=
  (canonical.gapCoding (bounds h).choose_spec).coloured

theorem bounded_realisable (h : boundingNumber ≠ ℵ₁) : (boundedExample h).Realisable :=
  (preserves_obstruction (bounds h).choose_spec ⟨_, canonical_realises⟩).1

theorem bounded_nonnormal (h : boundingNumber ≠ ℵ₁) :
    ¬ NormalSpace (boundedExample h).increments.Space :=
  (canonical.gapCoding (bounds h).choose_spec).not_normal

end TopologyByExample.GammaTowers
