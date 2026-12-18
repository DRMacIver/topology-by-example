/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteTreeBasis
public import TopologyByExample.Spaces.CofiniteTreeCovers
public import TopologyByExample.Spaces.SparseTwin003

/-!
# A tree of ultrafilter blocks

Each point belongs to two downward blocks and, except at the root,
one upward block. The second downward block lets a regular open
neighbourhood of a child omit its parent.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterBlockTree

open CofiniteTree

/-- The tree in which each block carries a fixed free ultrafilter. -/
abbrev Space := Tree (hyperfilter ℕ).toFilter

private def label : Space → ℕ
  | [] => 0
  | (_, n) :: _ => n

private theorem small_labels {K : Set Space} (hk : IsCompact K)
    {A : Set ℕ} (ha : A ∉ hyperfilter ℕ) : (K ∩ label ⁻¹' A).Finite := by
  by_contra hi
  obtain ⟨x, _, hacc⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hi hk inter_subset_left
  let V := {y | label y ∉ A ∨ y = x}
  have ho : IsOpen V := by
    have he : ∀ᶠ i in (hyperfilter ℕ).toFilter, i ∉ A := Ultrafilter.compl_mem_iff_notMem.mpr ha
    exact fun _ _ _ ↦ he.mono fun _ h ↦ Or.inl h
  obtain ⟨y, ⟨hy, hym⟩, hne⟩ := accPt_iff_nhds.mp hacc _
    (ho.mem_nhds (show x ∈ V from Or.inr rfl))
  exact hne (hy.resolve_left (not_not.mpr hym.2))

instance : AnticompactSpace Space := by
  constructor
  intro K hk
  have h : (label '' K).Finite := by
    by_contra hi
    obtain ⟨A, ha, hinf, hsmall⟩ := exists_infinite_subset_notMem hi (hyperfilter ℕ)
    apply hinf
    refine ((small_labels hk hsmall).image label).subset fun i hi ↦ ?_
    obtain ⟨x, hx, rfl⟩ := ha hi
    exact ⟨x, ⟨hx, hi⟩, rfl⟩
  have hm := SingleUltrafilter.notMem_of_finite hyperfilter_le_cofinite h
  exact (small_labels hk hm).subset fun _ hx ↦ ⟨hx, mem_image_of_mem _ hx⟩

instance : SequentiallyDiscreteSpace Space := AnticompactSpace.sequentiallyDiscreteSpace

/-- The tree of ultrafilter blocks is not countably paracompact. -/
theorem not_countablyParacompact : ¬ CountablyParacompactSpace Space :=
  tree_not_countablyParacompact

/-- Splitting the tree by the first step gives two infinite connected pieces. -/
theorem not_biconnected : ¬ BiconnectedSpace Space := tree_not_biconnected

end TopologyByExample.UltrafilterBlockTree
