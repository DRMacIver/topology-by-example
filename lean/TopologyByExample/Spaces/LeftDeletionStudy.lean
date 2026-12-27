/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionBases
public import TopologyByExample.Spaces.LeftDeletionCuts
public import TopologyByExample.Spaces.LeftDeletionHomogeneity
public import TopologyByExample.Spaces.LeftDeletionKCover
public import TopologyByExample.Spaces.LeftDeletionNetwork
public import TopologyByExample.Spaces.LeftDeletionNonregular
public import TopologyByExample.Spaces.LeftDeletionPunctiform
public import TopologyByExample.Spaces.LeftDeletionSelection
public import TopologyByExample.Spaces.LeftDeletionStrong
public import TopologyByExample.Spaces.LeftDeletionWeight

/-!
# Left deletion lines

This study includes the weighted refinement from Section 6 of
Jan van Mill's *On Countable Dense and n-homogeneity*, together with
the countable, category and null variants.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

/-- The two one-sided neighbourhood conditions used throughout the study. -/
theorem Line.neighbourhood {I : Rule} (x : Line I) {U : Set (Line I)} (hu : U ∈ 𝓝 x) :
    (∃ b > x.val, val ⁻¹' Ico x.val b ⊆ U) ∧
    ∀ a < x.val, ∃ y ∈ U, y.val ∈ Ioo a x.val :=
  ⟨right hu, fun _ h ↦ left hu h⟩

/-- The compact trace meets all irrational levels between zero and one. -/
theorem trace_profile : IsCompact trace ∧ MeasureTheory.volume trace = 0 ∧
    IsNowhereDense trace ∧ ∀ r ∈ Ioo (0 : ℝ) 1, Irrational r →
      ∃ x ∈ trace, CantorCofiniteArcs.cantorFun x = r :=
  ⟨compact_trace, null_trace, nowhere_dense_trace, fun _ hr ↦ trace_values hr⟩

end TopologyByExample.LeftDeletion
