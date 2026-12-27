/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCovering
import Mathlib.Tactic.TypeStar

/-!
# Star selections on products with compact subsets

A finite rectangle selection controls each compact vertical section.
This gives selections in the original cover even for a subspace of
the second factor whose dense points lie outside that subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

variable {𝒰 : Set (Set (X × Y))} {K : Set Y}

/-- A finite subfamily around one compact vertical section suffices on
a common horizontal neighbourhood, with open vertical neighbourhoods. -/
theorem compact_section (hk : IsCompact K) (ho : ∀ W ∈ 𝒰, IsOpen W)
    (hc : ⋃₀ 𝒰 = univ) (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∃ S ⊆ 𝒰, S.Finite ∧
      ∀ y ∈ K, ∃ W ∈ S, ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ U ×ˢ V ⊆ W := by
  choose W hw hm using fun y : Y ↦ covered hc (x, y)
  choose A B ha hb hx hy hs using
    fun y ↦ isOpen_prod_iff.mp (ho _ (hw y)) x y (hm y)
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover B hb fun y _ ↦ mem_iUnion.mpr ⟨y, hy y⟩
  refine ⟨⋂ i ∈ t, A i, isOpen_biInter_finset fun i _ ↦ ha i,
    mem_iInter₂.mpr fun i _ ↦ hx i, W '' t, image_subset_iff.mpr fun y _ ↦ hw y,
    t.finite_toSet.image W, ?_⟩
  intro y h
  obtain ⟨i, hi, hiy⟩ := mem_iUnion₂.mp (ht h)
  refine ⟨W i, mem_image_of_mem W hi, B i, hb i, hiy, ?_⟩
  exact fun p hp ↦ hs i ⟨mem_iInter₂.mp hp.1 i hi, hp.2⟩

/-- Family selections with full star over a compact subset of one factor. -/
theorem FamilyStar.compact_section (h : FamilyStar b X) (hk : IsCompact K)
    (ho : ∀ W ∈ 𝒰, IsOpen W) (hc : ⋃₀ 𝒰 = univ) :
    ∃ S ⊆ 𝒰, b.Small S ∧ ∀ x : X, ∀ y ∈ K, (x, y) ∈ star (⋃₀ S) 𝒰 := by
  choose U hu hm S hs hf he using fun x ↦ StarCover.compact_section hk ho hc x
  obtain ⟨s, hb, hh⟩ := h.elim U hu fun x ↦ ⟨x, hm x⟩
  refine ⟨⋃ i ∈ s, S i, iUnion₂_subset fun i _ ↦ hs i, hb.biUnion_finite hf, ?_⟩
  intro x y hy
  obtain ⟨i, hi, j, hj, a, ha, ha'⟩ := hh x
  obtain ⟨W, hw, V, -, hv, he₁⟩ := he i y hy
  obtain ⟨W', hw', V', -, hv', he₂⟩ := he j y hy
  exact mem_family_star.mpr ⟨W, hs i hw, he₁ ⟨hi, hv⟩, W',
    mem_iUnion₂.mpr ⟨j, hj, hw'⟩, (a, y), he₁ ⟨ha, hv⟩, he₂ ⟨ha', hv'⟩⟩

/-- A dense set in the whole second factor suffices for point selections
over each of its compact subsets. -/
theorem PointStar.compact_section (h : PointStar b X) (hk : IsCompact K) {D : Set Y}
    (hd : b.Small D) (hd' : Dense D) (ho : ∀ W ∈ 𝒰, IsOpen W) (hc : ⋃₀ 𝒰 = univ) :
    ∃ A : Set (X × Y), b.Small A ∧ ∀ x : X, ∀ y ∈ K, (x, y) ∈ star A 𝒰 := by
  choose U hu hm S hs _ he using fun x ↦ StarCover.compact_section hk ho hc x
  obtain ⟨s, hb, hh⟩ := h.elim U hu fun x ↦ ⟨x, hm x⟩
  have hb' : b.Small (s ×ˢ D) := by
    cases b
    · exact Finite.prod hb hd
    · exact Countable.prod hb hd
  refine ⟨s ×ˢ D, hb', ?_⟩
  intro x y hy
  obtain ⟨i, hi, a, ha, ha'⟩ := hh x
  obtain ⟨W, hw, V, hv, hy', he'⟩ := he i y hy
  obtain ⟨t, ht, ht'⟩ := hd'.inter_open_nonempty V hv ⟨y, hy'⟩
  exact mem_star.mpr ⟨W, hs i hw, he' ⟨hi, hy'⟩, (a, t), ⟨ha, ht'⟩, he' ⟨ha', ht⟩⟩

end TopologyByExample.StarCover
