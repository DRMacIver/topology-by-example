/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DeletionMooreCompact
public import TopologyByExample.Spaces.MooreLSpace.Category
public import TopologyByExample.Spaces.LeafBundle010
public import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.Category

/-!
# An isolated point of Moore's L-space

The least ordinal has an open singleton in the original space, hence
also in the countable-deletion refinement. The original L-space is of
second category but fails the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CountableDeletion.Moore

open OpenProblemFrontierSpaces OpenProblems.Solutions.MooreLSpace

/-- The original space has an isolated least point. -/
theorem isolated : HasIsolatedPoint MooreZfcLSpace :=
  ⟨⟨⊥⟩, isOpen_singleton_bot mooreZ _ mooreZ_linearIndependent
    (k := 0) fun β ↦ osc_succ_bot lowerTraceAxioms β⟩

/-- In particular Moore's L-space is of second category. -/
theorem second_category : ¬IsMeagre (univ : Set MooreZfcLSpace) :=
  have := isolated
  not_isMeagre_univ_of_hasIsolatedPoint

/-- The category obstruction in the unshifted summand applies to this space. -/
theorem not_baire : ¬BaireSpace MooreZfcLSpace :=
  OpenProblems.Solutions.MooreLSpace.not_baireSpace mooreZ _ mooreZ_linearIndependent
    (oscHypothesis_of _ _ coherentFTO_coherentSeq lowerTraceAxioms) uniformKronecker

/-- Its clopen basis gives total disconnectedness. -/
theorem totally_disconnected : TotallyDisconnectedSpace MooreZfcLSpace := by
  have := BasicSeparation.mooreZfcLSpace_zeroDimensional
  have := BasicSeparation.mooreZfcLSpace_t2
  infer_instance

/-- The ordinals indexing the points give the cardinality directly. -/
theorem cardinality : Cardinal.mk MooreZfcLSpace = Cardinal.aleph 1 := by
  let e : MooreZfcLSpace ≃ OmegaOne :=
    ⟨MooreSpace.toΩ, fun α ↦ ⟨α⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact (Cardinal.mk_congr e).trans OrdinalCardinalities.omegaOne

end TopologyByExample.CountableDeletion.Moore
