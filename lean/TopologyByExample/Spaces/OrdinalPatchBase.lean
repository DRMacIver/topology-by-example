/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchNeighbourhoods
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.LocalProperties

/-!
# An explicit compact-open base

Cut each compact patch by a final ray. The resulting sets form a base
of size at most the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.System

open Set Filter Topology TopologicalSpace Cardinal

/-- A cut below the apex, or the whole space when the cut is vacuous. -/
def cut (a b : OmegaOne) : Set OmegaOne :=
  if b < a then Ioi b else Set.univ

theorem cut_mem (a b : OmegaOne) : a ∈ cut a b := by
  unfold cut
  split
  · exact ‹b < a›
  exact mem_univ _

theorem cut_clopen (a b : OmegaOne) : IsClopen (cut a b) := by
  unfold cut
  split
  · exact ⟨isOpen_compl_iff.mp (by rw [compl_Ioi]; exact OmegaOne.isOpen_Iic b), isOpen_Ioi⟩
  exact isClopen_univ

variable (M : System)

/-- The basic compact neighbourhoods, indexed by the apex and the cut. -/
def piece (p : OmegaOne × OmegaOne) : Set M.Space :=
  M.point '' (M.patch p.1 ∩ cut p.1 p.2)

/-- The compact-open base. -/
def base : Set (Set M.Space) := range M.piece

theorem piece_mem (a b : OmegaOne) : M.point a ∈ M.piece (a, b) :=
  mem_image_of_mem _ ⟨M.mem a, cut_mem a b⟩

theorem piece_open (p : OmegaOne × OmegaOne) : IsOpen (M.piece p) :=
  M.open_piece _ (cut_clopen _ _).isOpen

theorem piece_compact (p : OmegaOne × OmegaOne) : IsCompact (M.piece p) :=
  ((M.compact p.1).inter_right (cut_clopen _ _).isClosed).image_of_continuousOn
    ((M.patch_continuous _).mono inter_subset_left)

theorem piece_small (a : OmegaOne) {U : Set M.Space} (hu : U ∈ 𝓝 (M.point a)) :
    ∃ b, M.piece (a, b) ⊆ U := by
  rw [M.nhds_eq, mem_map] at hu
  obtain ⟨V, hv, hs⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp hu
  by_cases h : ∃ b, b < a
  · obtain ⟨b, hba, ht⟩ := exists_Ioc_subset_of_mem_nhds hv h
    refine ⟨b, image_subset_iff.mpr fun x hx ↦ hs ⟨ht ⟨?_, M.bounded _ hx.1⟩, hx.1⟩⟩
    simpa [cut, hba] using hx.2
  refine ⟨a, image_subset_iff.mpr fun x hx ↦ hs ⟨?_, hx.1⟩⟩
  have hxa : x = a := le_antisymm (M.bounded _ hx.1) (le_of_not_gt fun h' ↦ h ⟨x, h'⟩)
  exact hxa.symm ▸ mem_of_mem_nhds hv

theorem basis : IsTopologicalBasis M.base := by
  refine isTopologicalBasis_of_isOpen_of_nhds (forall_mem_range.mpr M.piece_open) ?_
  intro x U hx hu
  obtain ⟨a, rfl⟩ := M.point.surjective x
  obtain ⟨b, hb⟩ := M.piece_small a (hu.mem_nhds hx)
  exact ⟨_, mem_range_self (a, b), M.piece_mem a b, hb⟩

theorem base_size : #M.base ≤ ℵ₁ :=
  mk_range_le.trans (by rw [mk_prod, lift_id, OrdinalCardinalities.omegaOne,
    mul_eq_self aleph0_lt_aleph_one.le])

theorem locally_countable : LocallyCountableSpace M.Space := by
  constructor
  intro x
  obtain ⟨a, rfl⟩ := M.point.surjective x
  exact ⟨_, (M.open_patch a).mem_nhds (mem_image_of_mem _ (M.mem a)), M.patch_countable a⟩

end TopologyByExample.OrdinalPatches.System
