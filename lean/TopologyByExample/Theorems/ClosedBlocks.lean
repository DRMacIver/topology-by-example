/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Theorems.AlphaProperties

/-!
# Spaces with an almost disjoint closed subbasis

Take an indexed family of sets whose pairwise intersections are
finite and use their complements as an open subbasis. Each block
has the cofinite topology if singletons are closed. One open set
then leaves only finitely many blocks to cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace Topology Filter

namespace TopologyByExample.ClosedBlocks

variable {X I : Type*}

/-- The topology with the given closed subbasis. -/
@[instance_reducible] def topology (B : I → Set X) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ F : Set I,
    F.Finite ∧ (∀ i ∈ F, x ∉ B i) ∧ Uᶜ ⊆ ⋃ i ∈ F, B i
  isOpen_univ _ _ := ⟨∅, finite_empty, by simp, by simp⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨F, hf, hxF, hF⟩ := hU x hx.1
    obtain ⟨G, hg, hxG, hG⟩ := hV x hx.2
    refine ⟨F ∪ G, hf.union hg, ?_, ?_⟩
    · exact fun i hi ↦ hi.elim (hxF i) (hxG i)
    · rw [compl_inter, biUnion_union]
      exact union_subset_union hF hG
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hu, hxU⟩ := hx
    obtain ⟨F, hf, hxF, hF⟩ := hS U hu x hxU
    exact ⟨F, hf, hxF, (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hF⟩

variable [t : TopologicalSpace X] {B : I → Set X}

/-- A space equipped with its almost disjoint presentation. -/
structure Presentation (B : I → Set X) : Prop where
  /-- The given topology is the subbasis topology. -/
  eq : t = topology B
  /-- Distinct blocks meet in finite sets. -/
  small : Pairwise fun i j ↦ (B i ∩ B j).Finite

namespace Presentation

variable (h : Presentation B)

include h

theorem basic {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ F : Set I, F.Finite ∧ (∀ i ∈ F, x ∉ B i) ∧ Uᶜ ⊆ ⋃ i ∈ F, B i := by
  rw [h.eq] at hu
  exact hu x hx

/-- Each block is closed. -/
theorem closed (i : I) : IsClosed (B i) := by
  rw [← isOpen_compl_iff, h.eq]
  intro x hx
  exact ⟨{i}, finite_singleton i, by simpa using hx, by simp⟩

/-- It suffices to test continuity on the blocks. -/
theorem continuous {Y : Type*} [TopologicalSpace Y] {f : Y → X}
    (hf : ∀ i, IsClosed (f ⁻¹' B i)) : Continuous f := by
  apply continuous_def.mpr
  intro U hu
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨F, hF, hyF, hc⟩ := h.basic hu (show f y ∈ U from hy)
  have ho := (hF.isClosed_biUnion fun i _ ↦ hf i).isOpen_compl
  refine mem_of_superset (ho.mem_nhds (x := y) ?_) ?_
  · intro hm
    obtain ⟨i, hi, hmi⟩ := mem_iUnion₂.mp hm
    exact hyF i hi hmi
  · intro z hz
    by_contra hn
    obtain ⟨i, hi, hmi⟩ := mem_iUnion₂.mp (hc hn)
    exact hz (mem_iUnion₂.mpr ⟨i, hi, hmi⟩)

/-- An open set meeting a block contains all but finitely many points of it. -/
theorem finite_sdiff {i : I} {U : Set X} (hU : IsOpen U)
    {x : X} (hx : x ∈ U) (hi : x ∈ B i) : (B i \ U).Finite := by
  obtain ⟨F, hf, hxF, hF⟩ := h.basic hU hx
  refine (hf.biUnion fun j hj ↦ h.small (show i ≠ j from
    fun he ↦ hxF j hj (he ▸ hi))).subset ?_
  intro y hy
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hF hy.2)
  exact mem_iUnion₂.mpr ⟨j, hj, hy.1, hyj⟩

omit h in
private theorem compact_of_compact_remainders {K : Set X}
    (ha : ∀ U : Set X, IsOpen U → ∀ x ∈ K, x ∈ U → IsCompact (K \ U)) :
    IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨s, hs⟩ := (ha _ (hU i) x hx hi).elim_finite_subcover U hU
    (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases hiy : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hiy⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hs ⟨hy, hiy⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

private theorem compact_of_subset_block {K : Set X} {i} (hK : K ⊆ B i) :
    IsCompact K :=
  compact_of_compact_remainders fun _ ho _ hx hu ↦
    ((h.finite_sdiff ho hu (hK hx)).subset (sdiff_subset_sdiff_left hK)).isCompact

/-- Every subset is compact. -/
theorem noetherian : NoetherianSpace X := by
  apply noetherianSpace_iff_isCompact.mpr
  intro K
  apply compact_of_compact_remainders
  intro U hU x _ hx
  obtain ⟨F, hf, _, hF⟩ := h.basic hU hx
  have he : K \ U = ⋃ i ∈ F, (K \ U) ∩ B i := by
    rw [← inter_iUnion₂]
    symm
    apply inter_eq_left.mpr
    exact fun _ hy ↦ hF hy.2
  rw [he]
  exact hf.isCompact_biUnion fun _ _ ↦ h.compact_of_subset_block inter_subset_right

end Presentation

end TopologyByExample.ClosedBlocks
