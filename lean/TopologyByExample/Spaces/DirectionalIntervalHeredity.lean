/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalSpread

/-!
# Hereditary separability of the factor

In an arbitrary subspace take representatives of a countable dense set of
levels. Their closure misses only isolated points, which form a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

private theorem isolated {Y : Type*} [TopologicalSpace Y] {f : Y → Point}
    (hf : IsEmbedding f) {D : Set Y} (hd : range (coord ∘ f) ⊆ closure ((coord ∘ f) '' D))
    {p : Y} (hp : p ∉ closure D) : IsOpen ({p} : Set Y) := by
  obtain ⟨U, hu, he⟩ := hf.toIsInducing.isOpen_iff.mp (isClosed_closure (s := D)).isOpen_compl
  have hm : f p ∈ U := show p ∈ f ⁻¹' U by rwa [he]
  obtain ⟨V, hv, hs⟩ := isOpen_iff.mp hu _ hm
  obtain ⟨W, hw, ho, hc⟩ := mem_nhds_iff.mp hv
  have hh : f ⁻¹' (coord ⁻¹' W ∩ sector (f p)) = {p} := by
    refine Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hc, mem_sector _⟩)
    rintro q ⟨hq, hq' | hq'⟩
    · exact hf.injective hq'
    have hl : coord (f q) ∈ closure ((coord ∘ f) '' D) := hd (mem_range_self q)
    obtain ⟨_, ⟨hz, hz'⟩, z, hzd, rfl⟩ := mem_closure_iff.mp hl (W ∩ approach (f p))
      (ho.inter (isOpen_approach _)) ⟨hq, hq'⟩
    have hmem : z ∈ f ⁻¹' U := hs ⟨hw hz, Or.inr hz'⟩
    rw [he] at hmem
    exact (hmem (subset_closure hzd)).elim
  rw [← hh]
  exact ((ho.preimage continuous_coord).inter (isOpen_sector _)).preimage hf.continuous

/-- Every subspace embedded in the directional interval is separable. -/
theorem separable_of_embedding {Y : Type*} [TopologicalSpace Y] {f : Y → Space}
    (hf : IsEmbedding f) : SeparableSpace Y := by
  let g : Y → Point := Subtype.val ∘ f
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.comp hf
  obtain ⟨T, ht, hs, hd⟩ := exists_countable_dense_subset (range (coord ∘ g))
  choose r hr using fun t : T ↦ hs t.property
  let D := range r
  have hc : Countable T := ht.to_subtype
  have hl : range (coord ∘ g) ⊆ closure ((coord ∘ g) '' D) :=
    hd.trans (closure_mono fun t h ↦ ⟨r ⟨t, h⟩, mem_range_self _, hr ⟨t, h⟩⟩)
  let U := (closure D)ᶜ
  have hu : U.Countable := by
    have : CountableSpread Space := countableSpread_of_hereditarilyLindelof
    have : CountableSpread Y := countableSpread_of_embedding hf
    apply CountableSpread.out
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    intro p hp
    exact ⟨{p}, isolated hg hl hp, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hp)⟩
  refine ⟨⟨D ∪ U, (countable_range _).union hu, fun y ↦ ?_⟩⟩
  by_cases h : y ∈ closure D
  · exact closure_mono subset_union_left h
  exact subset_closure (Or.inr h)

/-- A single coordinate gives a hereditarily separable space. -/
theorem hereditarilySeparable (ι : Type*) [Unique ι] : HereditarilySeparableSpace (ι → Space) :=
  ⟨fun _ ↦ separable_of_embedding ((Homeomorph.funUnique ι Space).isEmbedding.comp
    IsEmbedding.subtypeVal)⟩

end TopologyByExample.DirectionalInterval
