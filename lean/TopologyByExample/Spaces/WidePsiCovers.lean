/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WidePsi
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Theorems.Pracompactness
import Mathlib.Analysis.Real.Cardinality

/-!
# Compact blocks and incomplete stars in a large Ψ-space

An infinite countable subset of the ground meets a compact block
infinitely often. The star of any countable collection of the blocks
still misses some row tip.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.WidePsi

open Space

private theorem compact_block (A : Block) : IsCompact (block A) := by
  let f : A.val → Space := cell ∘ Subtype.val
  have ht : Tendsto f cofinite (𝓝 (tip A)) := by
    refine tendsto_nhds.mpr fun U ho hx ↦ mem_cofinite.mpr ?_
    refine ((ho A hx).preimage Subtype.val_injective.injOn).subset ?_
    exact fun d hd ↦ ⟨d.property, hd⟩
  simpa only [f, block, range_comp, Subtype.range_val] using ht.isCompact_insert_range_of_cofinite

instance : WeaklyLocallyCompactSpace Space where
  exists_compact_mem_nhds
    | cell d => ⟨_, isCompact_singleton, (open_cell d).mem_nhds rfl⟩
    | tip A => ⟨_, compact_block A, (open_block A).mem_nhds (by simp)⟩

private theorem hit {S : Set D} (hc : S.Countable) (hi : S.Infinite) :
    ∃ A : Block, (A.val ∩ S).Infinite := by
  by_contra! h
  have hh : MadFamilySpace.IsAD (insert S family) := by
    constructor
    · rintro A (rfl | ha)
      · exact ⟨hc, hi⟩
      exact maximal.prop.1 _ ha
    refine pairwise_insert.mpr ⟨maximal.prop.2, fun B hb _ ↦ ?_⟩
    have hf : (B ∩ S).Finite := h ⟨B, hb⟩
    exact ⟨inter_comm B S ▸ hf, hf⟩
  have hm : S ∈ family := maximal.le_of_ge hh (subset_insert S family) (mem_insert _ _)
  exact hi (by simpa using h ⟨S, hm⟩)

/-- Every sequence of isolated points has a cluster point. -/
theorem countablyPracompact : CountablyPracompactSpace Space := by
  refine ⟨range cell, dense, fun u hu ↦ ?_⟩
  choose f hf using hu
  by_cases h : (range f).Finite
  · have he : ∀ᶠ n in atTop, u n ∈ cell '' range f :=
      .of_forall fun n ↦ ⟨f n, mem_range_self _, hf n⟩
    obtain ⟨x, _, hx⟩ := (h.image cell).isCompact.exists_mapClusterPt_of_frequently he.frequently
    exact ⟨x, hx⟩
  obtain ⟨A, ha⟩ := hit (countable_range f) h
  have hh : ∃ᶠ n in atTop, u n ∈ block A := by
    refine Nat.frequently_atTop_iff_infinite.mpr fun hn ↦ ha ((hn.image f).subset ?_)
    rintro _ ⟨hm, n, rfl⟩
    exact ⟨n, show u n ∈ block A from (hf n) ▸ (mem_block _ _).mpr hm, rfl⟩
  obtain ⟨x, _, hx⟩ := (compact_block A).exists_mapClusterPt_of_frequently hh
  exact ⟨x, hx⟩

/-- Already the ground contains more than two to the continuum many points. -/
theorem not_small : ¬ #Space ≤ 2 ^ 𝔠 := by
  intro h
  have hi : #I ≤ #Space := mk_le_of_injective (f := fun i ↦ cell (i, 0))
    fun _ _ he ↦ (Prod.mk.inj (cell.inj he)).1
  unfold I at hi
  rw [mk_set, mk_set, mk_real] at hi
  exact (cantor _).not_ge (hi.trans h)

private theorem uncountable : ¬ (univ : Set I).Countable := by
  intro h
  have hi := mk_le_aleph0_iff.mpr (countable_univ_iff.mp h)
  unfold I at hi
  rw [mk_set, mk_set, mk_real] at hi
  exact ((cantor 𝔠).trans (cantor _)).not_ge (hi.trans aleph0_le_continuum)

/-- A countable selection from the block cover misses some row, including its tip. -/
theorem not_starLindelof : ¬ StarCover.StarLindelof Space := by
  intro h
  have hc : ⋃₀ range block = Set.univ := by
    refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
    cases x with
    | cell d => exact ⟨_, mem_range_self (rows d.1), (mem_block _ _).mpr rfl⟩
    | tip A => exact ⟨_, mem_range_self A, by simp⟩
  obtain ⟨V, hv, hn, hs⟩ := h _ (forall_mem_range.mpr open_block) hc
  have hcnt : (⋃₀ V).Countable := by
    refine Countable.sUnion (show V.Countable from hn) fun U hu ↦ ?_
    obtain ⟨A, rfl⟩ := hv hu
    exact countable_block A
  have hg := hcnt.preimage (show Function.Injective cell from fun _ _ h ↦ cell.inj h)
  refine uncountable ((hg.image Prod.fst).mono fun i _ ↦ ?_)
  have hm : tip (rows i) ∈ StarCover.star (⋃₀ V) (range block) := hs.symm ▸ mem_univ _
  obtain ⟨A, ha, x, hx, ha'⟩ := StarCover.mem_star_range.mp hm
  obtain rfl := (tip_mem_block _ _).mp ha
  rcases ha' with rfl | ⟨d, hd, rfl⟩
  · obtain ⟨U, hu, ht⟩ := mem_sUnion.mp hx
    obtain ⟨B, rfl⟩ := hv hu
    obtain rfl := (tip_mem_block _ _).mp ht
    exact ⟨(i, 0), mem_sUnion.mpr ⟨_, hu, (mem_block _ _).mpr rfl⟩, rfl⟩
  exact ⟨d, hx, hd⟩

end TopologyByExample.WidePsi
