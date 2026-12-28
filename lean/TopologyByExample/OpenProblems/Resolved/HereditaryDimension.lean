/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua

/-!
# The hereditary dimension test in TBE-OP-0921

The predicate allows the zero-dimensional alternative for every subspace,
including the whole witness. A singleton meets this requirement. The question
requiring the witness itself to be strongly infinite-dimensional is stronger.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.HereditaryDimension

/-- Every space failing the weak dimension test is nonempty, and in a Polish
space any singleton is a totally disconnected Gδ meeting the hereditary test. -/
public theorem op0921 :
    HoustonAndNadlerContinua.LelekStronglyInfDimPolishContainsTotallyDisconnectedHsidGDelta := by
  intro X _ hX h
  obtain ⟨x⟩ : Nonempty X := by
    by_contra! he
    apply h
    intro A B _
    exact ⟨fun _ ↦ ∅, fun _ ↦ ∅, fun _ ↦ ⟨isOpen_empty, isOpen_empty, by simp,
      fun y ↦ isEmptyElim y, fun y ↦ isEmptyElim y⟩, eq_empty_of_forall_notMem fun y ↦
      isEmptyElim y⟩
  refine ⟨{x}, singleton_nonempty x, isClosed_singleton.isGδ,
    totallyDisconnectedSpace_subtype_iff.mpr isTotallyDisconnected_singleton, ?_⟩
  intro S _
  left
  rw [SmallInductiveDimLe]
  intro y U _ hy
  refine ⟨univ, isOpen_univ, mem_univ _, ?_, frontier_univ⟩
  intro z _
  exact Subsingleton.elim y z ▸ hy

end TopologyByExample.OpenProblems.Resolved.HereditaryDimension
