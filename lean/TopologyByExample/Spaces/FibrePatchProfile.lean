/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchLocal
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.CompactHausdorffCore
public import Mathlib.Topology.Spectral.Prespectral

/-!
# Local and compact structure of the patches

The compact open cuts form a basis. Countability of each sheet
implies countability of every compact subset and scatteredness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Topology TopologicalSpace Filter Cardinal

variable {Y : Type} [TopologicalSpace Y] [T2Space Y] (M : System Y)

omit [T2Space Y] in
theorem cuts_basis : IsTopologicalBasis (range (fun p : Point Y × ℕ ↦ M.cut p.1 p.2)) := by
  refine isTopologicalBasis_of_isOpen_of_nhds (forall_mem_range.mpr fun _ ↦ M.open_cut _ _) ?_
  intro x U hx hu
  obtain ⟨a, rfl⟩ := M.point.surjective x
  obtain ⟨n, hn⟩ := M.open_iff.mp hu a hx
  exact ⟨_, mem_range_self (a, n), M.cut_mem a n, hn⟩

omit [T2Space Y] in
theorem compact_basis : PrespectralSpace M.Space :=
  PrespectralSpace.of_isTopologicalBasis M.cuts_basis
    (forall_mem_range.mpr fun _ ↦ M.cut_compact _ _)

theorem clopen_basis : ZeroDimensionalSpace M.Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_ M.cuts_basis
  exact forall_mem_range.mpr fun _ ↦ ⟨(M.cut_compact _ _).isClosed, M.open_cut _ _⟩

omit [T2Space Y] in
theorem locally_countable : LocallyCountableSpace M.Space := by
  constructor
  intro p
  obtain ⟨x, rfl⟩ := M.point.surjective p
  exact ⟨_, (M.open_sheet x).mem_nhds (M.sheet_mem x), M.sheet_countable x⟩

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

omit [T2Space Y] in
theorem compact_countable {K : Set M.Space} (h : IsCompact K) : K.Countable := by
  obtain ⟨s, hs⟩ := h.elim_finite_subcover M.sheet M.open_sheet
    (fun x _ ↦ mem_iUnion.mpr ⟨x.val, M.sheet_mem _⟩)
  exact (s.countable_toSet.biUnion fun i _ ↦ M.sheet_countable i).mono hs

end TopologyByExample.FibrePatches.System
