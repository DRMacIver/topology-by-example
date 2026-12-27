/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchImages
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Scatteredness and compact subsets

The clopen sheets are countable compact Hausdorff spaces. Compact
subsets meet only finitely many sheets in a suitable cover.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set Filter Topology TopologicalSpace

variable (M : System)

theorem scattered : ScatteredSpace M.Space := by
  constructor
  intro S hs
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨a, rfl⟩ := M.point.surjective x
  let K := M.sheet a
  let F : Set K := Subtype.val ⁻¹' S
  have : CompactSpace K := isCompact_iff_compactSpace.mp (M.sheet_compact a)
  have : Countable K := (M.sheet_countable a).to_subtype
  have hK : ScatteredSpace K := CompactHausdorff.compact_t2_countable_scattered
  have hp := hs.open_inter (M.open_sheet a)
  have hf : Preperfect F := by
    refine preperfect_iff_nhds.mpr fun y hy U hu ↦ ?_
    rw [nhds_subtype, mem_comap] at hu
    obtain ⟨V, hv, hv'⟩ := hu
    obtain ⟨z, ⟨hz, hzK, hzS⟩, hn⟩ :=
      preperfect_iff_nhds.mp hp y.val ⟨y.property, hy⟩ V hv
    exact ⟨⟨z, hzK⟩, ⟨hv' hz, hzS⟩, fun e ↦ hn (congrArg Subtype.val e)⟩
  have hm : (⟨M.point a, M.sheet_mem a⟩ : K) ∈ F := hx
  rw [hK.eq_empty_of_preperfect F hf] at hm
  exact hm

theorem compact_countable {K : Set M.Space} (h : IsCompact K) : K.Countable := by
  obtain ⟨s, hs⟩ := h.elim_finite_subcover M.sheet M.open_sheet
    (fun x _ ↦ mem_iUnion.mpr ⟨x.val, M.sheet_mem _⟩)
  exact (s.countable_toSet.biUnion fun i _ ↦ M.sheet_countable i).mono hs

theorem not_lindelof : ¬LindelofSpace M.Space := by
  intro h
  obtain ⟨s, hs, ht⟩ := isLindelof_univ.elim_countable_subcover M.sheet M.open_sheet
    (fun x _ ↦ mem_iUnion.mpr ⟨x.val, M.sheet_mem _⟩)
  have hc := (hs.biUnion fun i _ ↦ M.sheet_countable i).mono ht
  exact M.uncountable hc

end TopologyByExample.TwinPatches.System
