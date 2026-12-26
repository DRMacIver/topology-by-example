/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitBranchTopology
import Mathlib.Topology.DiscreteSubset

/-!
# Compact sets in split branch spaces

If a compact set meets a branch infinitely, then it must contain some
upper point of that branch. In particular, a family detecting every positive
set of bounded height gives a space that fails the compact generation test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SplitBranch

variable {X : Type*} [Levels X] [Family X] {K : Set X} {B : Branch X}

/-- Compact sets have bounded heights. -/
theorem bounded (hK : IsCompact K) : ∃ a, ∀ x ∈ K, height x < a := by
  have hcov : K ⊆ ⋃ a : ℝ, {x : X | height x < a} :=
    fun x _ ↦ mem_iUnion.mpr ⟨height x + 1, lt_add_of_pos_right _ zero_lt_one⟩
  have hd : Directed (· ⊆ ·) (fun a : ℝ ↦ {x : X | height x < a}) :=
    fun a b ↦ ⟨max a b, fun z h ↦ (show height z < a from h).trans_le (le_max_left a b),
      fun z h ↦ (show height z < b from h).trans_le (le_max_right a b)⟩
  obtain ⟨a, ha⟩ := hK.elim_directed_cover _ isOpen_ray hcov hd
  exact ⟨a, fun _ hx ↦ ha hx⟩

/-- A branch is closed. -/
theorem isClosed_support (hB : B ∈ branches) : IsClosed B.support := by
  classical
  let d : Deletion X := ⟨B, hB, ∅⟩
  apply isOpen_compl_iff.mp
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨_, ?_, isOpen_basic (height x + 1) {d} ∅, ?_⟩
  · exact fun _ hy h ↦ Finset.notMem_empty _ (hy.2.2 d (Finset.mem_singleton_self _) h).2
  exact ⟨lt_add_of_pos_right _ zero_lt_one, Finset.notMem_empty _, fun t ht he ↦
    (hx (by rw [Finset.mem_singleton.mp ht] at he; exact he)).elim⟩

/-- An upper side is closed since one can delete a branch and retain any
given point of its lower side. -/
theorem isClosed_upper (hB : B ∈ branches) : IsClosed B.upper := by
  classical
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  let d : Deletion X := ⟨B, hB, {x}⟩
  refine ⟨_, ?_, isOpen_basic (height x + 1) {d} ∅, ?_⟩
  · intro y hy hu
    exact disjoint_left.mp B.disjoint (hy.2.2 d (Finset.mem_singleton_self _) (.inr hu)).1 hu
  refine ⟨lt_add_of_pos_right _ zero_lt_one, Finset.notMem_empty _, ?_⟩
  intro t ht
  rw [Finset.mem_singleton.mp ht]
  exact fun h ↦ ⟨h.resolve_right hx, Finset.mem_singleton_self _⟩

/-- Every subset of the lower part of a branch is discrete. -/
theorem isDiscrete_of_subset_lower (hB : B ∈ branches) (h : K ⊆ B.lower) : IsDiscrete K := by
  classical
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  intro x hx
  let d : Deletion X := ⟨B, hB, {x}⟩
  refine ⟨_, isOpen_basic (height x + 1) {d} ∅, Subset.antisymm ?_ ?_⟩
  · rintro y ⟨hy, hy'⟩
    exact Finset.mem_singleton.mp (hy.2.2 d (Finset.mem_singleton_self _) (.inl (h hy'))).2
  refine singleton_subset_iff.mpr ⟨⟨lt_add_of_pos_right _ zero_lt_one,
    Finset.notMem_empty _, ?_⟩, hx⟩
  intro t ht _
  rw [Finset.mem_singleton.mp ht]
  exact ⟨h hx, Finset.mem_singleton_self _⟩

/-- An infinite intersection of a compact set with a branch forces the compact
set to contain an upper point of that branch. -/
theorem meets_upper (hK : IsCompact K) (hB : B ∈ branches) (hi : (K ∩ B.support).Infinite) :
    (K ∩ B.upper).Nonempty := by
  by_contra h
  apply hi
  apply (hK.inter_right (isClosed_support hB)).finite
  apply isDiscrete_of_subset_lower hB
  rintro x ⟨hx, hx'⟩
  exact hx'.resolve_right fun he ↦ h ⟨x, hx, he⟩

/-- The origin is relatively isolated in a set which is not positive. -/
theorem isOpen_origin_preimage (h : ¬Positive branches K) :
    IsOpen ((Subtype.val : K → X) ⁻¹' {origin}) := by
  classical
  by_contra hn
  apply h
  intro a ha s hs
  let U := {x : X | height x < a} ∩ ⋂ B ∈ s, B.supportᶜ
  have ho : IsOpen U := (isOpen_ray a).inter (isOpen_biInter_finset fun B hB ↦
    (isClosed_support (hs hB)).isOpen_compl)
  by_contra h'
  apply hn
  have he : (Subtype.val : K → X) ⁻¹' {origin} = Subtype.val ⁻¹' U := by
    ext x
    constructor
    · intro hx
      have he : x.val = origin := hx
      change x.val ∈ U
      rw [he]
      exact ⟨height_origin.trans_lt ha, mem_iInter₂.mpr fun B _ ↦ B.origin_notMem⟩
    intro hx
    by_contra hn
    exact h' ⟨x.val, x.property, height_pos hn, hx.1, mem_iInter₂.mp hx.2⟩
  rw [he]
  exact ho.preimage continuous_subtypeVal

/-- The origin is not isolated in the entire space. -/
theorem not_isOpen_origin : ¬IsOpen ({origin} : Set X) := by
  intro h
  obtain ⟨_, ⟨a, s, F, rfl⟩, ha, hs⟩ :=
    basis.exists_subset_of_mem_open (mem_singleton (origin : X)) h
  obtain ⟨x, hx, hpos⟩ := fresh_basic le_rfl (height_origin.symm.trans_lt ha.1) s F
  have he : x = origin := hs hx
  exact hpos.ne ((congrArg height he).trans height_origin).symm

/-- Failure of compact generation when the origin is isolated in every compact subspace. -/
theorem not_kOne (h : ∀ K : Set X, IsCompact K → ¬Positive branches K) :
    ¬CompactlyCoherentSpace X := by
  intro hc
  exact not_isOpen_origin (X := X) (CompactlyCoherentSpace.isOpen_iff.mpr
    fun K hK ↦ isOpen_origin_preimage (h K hK))

/-- A detecting family of branches prevents compact generation. -/
theorem not_kOne_of_detects (h : Detects (branches (X := X))) :
    ¬CompactlyCoherentSpace X := by
  apply not_kOne
  intro K hK hp
  obtain ⟨B, hB, hi, hl, hu⟩ := h K (bounded hK) hp
  obtain ⟨x, hx, hx'⟩ := meets_upper hK hB (hi.mono fun _ hy ↦ ⟨hl hy, .inl hy⟩)
  exact hu hx' hx

end TopologyByExample.SplitBranch
