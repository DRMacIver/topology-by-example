/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftDeletionNullTrace
public import TopologyByExample.Spaces.LeftDeletionTopology
public import TopologyByExample.Theorems.LeafBundle005

/-!
# A closed set supporting the rational cuts obstruction

If the trace of the Cantor staircase is small, its left cuts are
allowed deletions. The open final rays on this closed subspace
obstruct the Menger selection principle.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LeftDeletion

open CantorCofiniteArcs CoverGames

namespace Line

variable {I : Rule}

theorem trace_hole (h : TraceSmall I) {x : ℝ} (hx : x ∈ trace) :
    Hole I x (trace ∩ Iio x) := by
  refine ⟨I.mono inter_subset_left (h x), inter_subset_right, ?_⟩
  rw [inter_comm, ← insert_inter_of_mem hx, insert_Iio]
  exact isClosed_Iic.inter compact_trace.isClosed

theorem trace_cuts (h : TraceSmall I) (q : ℝ) :
    IsOpen {x : Line I | x.val ∉ trace ∨ q ≤ cantorFun x.val} := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  by_cases hm : x.val ∈ trace
  · have hf := trace_hole h hm
    have ho := (basic isOpen_univ hf).mem_nhds
      (show x ∈ val ⁻¹' (univ \ (trace ∩ Iio x.val)) from ⟨mem_univ _, hf.avoids⟩)
    refine mem_of_superset ho fun y hy ↦ or_iff_not_imp_left.mpr fun h' ↦ ?_
    exact le_trans (hx.resolve_left (not_not.mpr hm))
      (cantorFun_monotone (le_of_not_gt fun hn ↦ hy.2 ⟨not_not.mp h', hn⟩))
  exact mem_of_superset
    ((compact_trace.isClosed.isOpen_compl.preimage continuous_val).mem_nhds
      (show x ∈ val ⁻¹' traceᶜ from hm)) (fun _ hy ↦ Or.inl hy)

theorem not_menger (h : TraceSmall I) : ¬Wins .point .fin .sequence (Line I) := by
  refine MengerMore.cuts (val ⁻¹' trace) (cantorFun ∘ val)
    (continuous_cantorFun.comp continuous_val) (fun q ↦ trace_cuts h q) ?_
  intro r hr hirr
  obtain ⟨x, hx, he⟩ := trace_values ⟨hr.1, hr.2.trans (by norm_num)⟩ hirr
  exact ⟨⟨x⟩, hx, he⟩

end Line

end TopologyByExample.LeftDeletion
