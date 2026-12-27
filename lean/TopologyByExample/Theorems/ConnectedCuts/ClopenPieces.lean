/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Clopen

/-!
# Clopen pieces in a clopen partition

Choose one clopen subset inside each cell of a clopen partition. Every
subunion of these pieces is clopen, as can be checked one cell at a time.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

variable {X ι : Type*} [TopologicalSpace X] {C U : ι → Set X}

theorem clopen_pieces (hc : ∀ i, IsClopen (C i)) (hd : Pairwise (Disjoint on C))
    (hX : ⋃ i, C i = univ) (hu : ∀ i, IsClopen (U i)) (hs : ∀ i, U i ⊆ C i)
    (J : Set ι) : IsClopen (⋃ i ∈ J, U i) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_biUnion fun i _ ↦ (hu i).isOpen⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, C i from hX.symm ▸ mem_univ x)
  have he : ∀ y ∈ C i, ∀ j, y ∈ U j → i = j := by
    intro y hy j hy'
    exact Classical.byContradiction fun h ↦ Set.disjoint_left.mp (hd h) hy (hs j hy')
  by_cases hj : i ∈ J
  · refine ⟨C i \ U i, ?_, (hc i).isOpen.sdiff (hu i).isClosed,
      hi, fun h ↦ hx (mem_iUnion₂.mpr ⟨i, hj, h⟩)⟩
    intro y hy h
    obtain ⟨j, _, hy'⟩ := mem_iUnion₂.mp h
    exact hy.2 ((he y hy.1 j hy').symm ▸ hy')
  · refine ⟨C i, ?_, (hc i).isOpen, hi⟩
    intro y hy h
    obtain ⟨j, hj', hy'⟩ := mem_iUnion₂.mp h
    exact hj ((he y hy j hy').symm ▸ hj')

end TopologyByExample.ConnectedCuts
