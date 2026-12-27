/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchLocal
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.GDelta.Basic

/-!
# Separation and diagonal of two-sheeted patches

The projection detects pairs of distinct codes. One further open
neighbourhood of the diagonal suffices to exclude all pairs of twins.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches.System

open Set Topology TopologicalSpace Filter Cardinal

variable (M : System)

theorem cuts_basis : IsTopologicalBasis (range (fun p : Point × ℕ ↦ M.cut p.1 p.2)) := by
  refine isTopologicalBasis_of_isOpen_of_nhds (forall_mem_range.mpr fun _ ↦ M.open_cut _ _) ?_
  intro x U hx hu
  obtain ⟨a, rfl⟩ := M.point.surjective x
  obtain ⟨n, hn⟩ := M.open_iff.mp hu a hx
  exact ⟨_, mem_range_self (a, n), M.cut_mem a n, hn⟩

theorem compact_basis : PrespectralSpace M.Space :=
  PrespectralSpace.of_isTopologicalBasis M.cuts_basis
    (forall_mem_range.mpr fun _ ↦ M.cut_compact _ _)

theorem clopen_basis : ZeroDimensionalSpace M.Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_ M.cuts_basis
  exact forall_mem_range.mpr fun _ ↦ ⟨(M.cut_compact _ _).isClosed, M.open_cut _ _⟩

theorem locally_countable : LocallyCountableSpace M.Space := by
  constructor
  intro p
  obtain ⟨x, rfl⟩ := M.point.surjective p
  exact ⟨_, (M.open_sheet x).mem_nhds (M.sheet_mem x), M.sheet_countable x⟩

theorem cardinality : #M.Space = 𝔠 :=
  (Cardinal.mk_congr M.point.symm).trans point_size

theorem diagonal : IsGδ (Set.diagonal M.Space) := by
  let f : M.Space × M.Space → Code × Code := Prod.map M.code M.code
  have hf : Continuous f := M.continuous_code.prodMap M.continuous_code
  have hg : IsGδ (Set.diagonal Code) := isClosed_diagonal.isGδ
  let U := ⋃ x : Point, M.sheet x ×ˢ M.sheet x
  have ho : IsOpen U := isOpen_iUnion fun x ↦ (M.open_sheet x).prod (M.open_sheet x)
  have he : Set.diagonal M.Space = (f ⁻¹' Set.diagonal Code) ∩ U := by
    ext ⟨x, y⟩
    constructor
    · intro h
      change x = y at h
      subst y
      obtain ⟨a, rfl⟩ := M.point.surjective x
      exact ⟨rfl, mem_iUnion.mpr ⟨a, M.sheet_mem a, M.sheet_mem a⟩⟩
    rintro ⟨hc, hu⟩
    obtain ⟨a, hx, hy⟩ := mem_iUnion.mp hu
    exact M.sheet_inj a hx hy hc
  exact he.symm ▸ (hg.preimage hf).inter ho.isGδ

end TopologyByExample.TwinPatches.System
