/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PathsWithoutSequences
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Sphere maps into ultraconnected spaces

If the space has no injective convergent sequence, every continuous
image of a sequentially compact space is finite. Ultraconnectedness
gives all the points in the image a common specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UltraconnectedSpace

variable {X : Type*} [TopologicalSpace X] [UltraconnectedSpace X]

/-- Every finite family of points has a common specialisation. -/
theorem common_specialization [Nonempty X] {S : Set X} (hS : S.Finite) :
    ∃ p : X, ∀ x ∈ S, x ⤳ p := by
  induction S, hS using Set.Finite.induction_on with
  | empty => exact ⟨Classical.arbitrary X, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨p, hp⟩ := ih
    obtain ⟨q, hx, hq⟩ := exists_specializes x p
    refine ⟨q, fun y hy ↦ ?_⟩
    rcases mem_insert_iff.mp hy with rfl | hy
    · exact hx
    exact (hp y hy).trans hq

/-- Without an injective convergent sequence, every map from a sequentially compact
domain into a nonempty ultraconnected space contracts. -/
theorem nullhomotopic_of_no_sequence [Nonempty X] (hn : ¬HasNontrivialConvergentSequence X)
    {Y : Type*} [TopologicalSpace Y] [SeqCompactSpace Y] (f : C(Y, X)) : f.Nullhomotopic := by
  obtain ⟨p, hp⟩ := common_specialization
    (finite_range_of_seqCompact_of_no_injective_sequence f.continuous hn)
  exact ⟨p, SpecializationContractions.homotopic_of_specializes fun y ↦ hp _ (mem_range_self y)⟩

/-- A nonempty ultraconnected space without injective convergent sequences
is weakly contractible. -/
theorem weakContractible_of_no_sequence (hn : ¬HasNontrivialConvergentSequence X)
    (hne : ¬IsEmpty X) : LocalHomotopy.WeakContractible X := by
  have := not_isEmpty_iff.mp hne
  exact ⟨this, fun _ f ↦ nullhomotopic_of_no_sequence hn f⟩

end TopologyByExample.UltraconnectedSpace
