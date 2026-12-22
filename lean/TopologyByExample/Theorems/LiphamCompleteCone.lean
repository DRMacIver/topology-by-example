/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeBlowUp
import Mathlib.Tactic.TypeStar

/-!
# Complete metrizability of cone blow-ups

The graph and the fibre cover the metrizable blow-up by two completely metrizable
subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ConeBlowUp

variable {M : Type*} [MetricSpace M] {p : M} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D]

/-- A cone blow-up with completely metrizable base and fibre is completely metrizable. -/
theorem isCompletelyMetrizableSpace [IsCompletelyMetrizableSpace M]
    [IsCompletelyMetrizableSpace D] : IsCompletelyMetrizableSpace (ConeBlowUp M p D) := by
  have : MetrizableSpace (ConeBlowUp M p D) := metrizableSpace
  have : IsCompletelyMetrizableSpace ({p}ᶜ : Set M) :=
    isOpen_compl_singleton.isCompletelyMetrizableSpace
  have : IsCompletelyMetrizableSpace (range (graph (M := M) (p := p) (D := D))) :=
    (Homeomorph.isCompletelyMetrizableSpace_iff
      isOpenEmbedding_graph.isEmbedding.toHomeomorph).mp inferInstance
  have : IsCompletelyMetrizableSpace (range (fibre (M := M) (p := p) (D := D))) :=
    (Homeomorph.isCompletelyMetrizableSpace_iff
      isClosedEmbedding_fibre.isEmbedding.toHomeomorph).mp inferInstance
  refine isCompletelyMetrizableSpace_of_union_eq_univ (A := range graph) (B := range fibre) ?_
  ext z
  rw [mem_union, mem_range_graph_iff, mem_range_fibre_iff]
  exact iff_of_true (ne_or_eq z.val.1 p) trivial

end TopologyByExample.ConeBlowUp
