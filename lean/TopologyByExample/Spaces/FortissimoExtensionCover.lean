/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubparacompactClosedCover
public import TopologyByExample.Spaces.UltrafilterFortissimo
public import TopologyByExample.Theorems.LeafBundle026
public import TopologyByExample.Theorems.TinyBundle018

/-!
# Refinements on the ultrafilter extension of a Fortissimo space

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFortissimo

noncomputable section

variable {A : Type}

/-- The Fortissimo space embeds as a closed subspace. -/
private theorem embedding (A : Type) :
    IsClosedEmbedding (UltrafilterAttachment.base : Fortissimo A → Space A) :=
  UltrafilterAttachment.isClosedEmbedding_base

/-- The closed Fortissimo copy, followed by the singletons of the core. -/
private def pieces (A : Type) : ℕ → Set (Space A)
  | 0 => range (UltrafilterAttachment.base : Fortissimo A → Space A)
  | n + 1 => {(UltrafilterAttachment.core n : Space A)}

private theorem closed_pieces (n : ℕ) : IsClosed (pieces A n) := by
  let : T1Space (Space A) := t1
  cases n with
  | zero => exact (embedding A).isClosed_range
  | succ n => exact isClosed_singleton

private theorem cover_pieces (A : Type) : ⋃ n, pieces A n = univ := by
  refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
  rcases x with (n | y)
  · exact ⟨n + 1, mem_singleton (UltrafilterAttachment.core n : Space A)⟩
  · exact ⟨0, mem_range_self (f := (UltrafilterAttachment.base : Fortissimo A → Space A)) y⟩

variable [Uncountable A]

private theorem ultra (n : ℕ) : UltraparacompactSpace (pieces A n) := by
  cases n with
  | zero =>
    let e : Fortissimo A ≃ₜ pieces A 0 := (embedding A).isEmbedding.toHomeomorph
    have : AlmostDiscreteSpace (Fortissimo A) := Fortissimo.almostDiscreteSpace
    exact (Homeomorph.ultra_iff e).mp AlmostDiscreteSpace.ultraparacompact
  | succ n =>
    have : Subsingleton (pieces A (n + 1)) :=
      inferInstanceAs (Subsingleton ({(UltrafilterAttachment.core n : Space A)} : Set (Space A)))
    refine ⟨fun U ho hc ↦ ⟨fun _ ↦ U, fun _ ↦ ⟨ho, hc, fun v hv ↦ ⟨v, hv, Subset.rfl⟩⟩,
      fun x ↦ ?_⟩⟩
    rintro v ⟨_, hv⟩ w ⟨_, hw⟩
    ext y
    rw [Subsingleton.elim y x]
    exact iff_of_true hv hw

/-- Countably many closed countably metacompact pieces cover the space. -/
theorem countably_meta : CountablyMetacompactSpace (Space A) := by
  refine countablyMetacompactSpace_of_countable_closed_cover (pieces A)
    closed_pieces (cover_pieces A) fun n ↦ ?_
  have : UltraparacompactSpace (pieces A n) := ultra n
  have : StronglyParacompactSpace (pieces A n) := strong_of_ultra
  have : ParacompactSpace (pieces A n) := paracompact_of_strong
  infer_instance

/-- Countably many closed subparacompact pieces cover the space. -/
theorem subpara : SubparacompactSpace (Space A) := by
  refine ClosedRefinements.countable_closed_cover (pieces A) closed_pieces
    (cover_pieces A) fun n ↦ ?_
  have : UltraparacompactSpace (pieces A n) := ultra n
  exact subpara_of_ultra

end

end TopologyByExample.UltrafilterFortissimo
