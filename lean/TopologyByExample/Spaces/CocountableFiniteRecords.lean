/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRecordTests
public import TopologyByExample.Operators.CocountableRefinementClosure
import Mathlib.Analysis.Real.Cardinality

/-!
# The cocountable refinement of the space of finite records

Every basic neighbourhood contains records with every label, so no
point is isolated even after countable deletions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.FiniteRecords

open Point CocountableRefinement

theorem refinement_nonempty : Nonempty (CocountableRefinement Point) :=
  ⟨ofOrig (node 0 ∅ [] [])⟩

theorem refinement_nontrivial : Nontrivial (CocountableRefinement Point) :=
  ⟨ofOrig (node 0 ∅ [] []), ofOrig (node 1 ∅ [] []), by simp [ofOrig]⟩

/-- Even countable deletions cannot reduce a basic neighbourhood to a singleton. -/
theorem refinement_not_hasIsolatedPoint : ¬HasIsolatedPoint (CocountableRefinement Point) := by
  refine crowded_iff.mpr ?_
  rintro U ho ⟨x, hx⟩ hc
  obtain ⟨m, hs⟩ := ho _ hx
  obtain ⟨k, hk, he⟩ := realize subset_rfl (required_finite x) m
  have h : (univ : Set Label).Countable := by
    refine (hc.image label).mono fun i _ ↦ ?_
    obtain ⟨y, hy, hi, hr, ha⟩ := he i
    refine ⟨y, hs ⟨?_, ?_⟩, hi⟩
    · rw [hr]
      exact subset_insert _ _
    intro z hz hle
    rw [ha] at hz
    rcases hz with rfl | hz
    · exact (hk.not_ge (hy ▸ hle)).elim
    exact required_allowed _ hz
  have hle := mk_le_aleph0_iff.mpr (countable_univ_iff.mp h)
  unfold Label at hle
  rw [mk_set, mk_set, mk_real] at hle
  exact ((cantor 𝔠).trans (cantor _)).not_ge (hle.trans aleph0_le_continuum)

end TopologyByExample.FiniteRecords
