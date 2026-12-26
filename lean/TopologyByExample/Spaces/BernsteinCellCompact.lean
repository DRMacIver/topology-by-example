/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinCellBase

/-!
# Compactness and the remainders of the Bernstein cell

To cover all markers it suffices to cover the extra point and finitely many blocks,
one for each remaining tag. The markers then control all but finitely many leaves by
compactness of the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.BernsteinCell

/-- A leaf and the markers carrying its tag. -/
def block (d : D) : Set Space := insert (leaf d) (mark '' {y | tag y = d})

/-- Every neighbourhood of the leaf contains all but finitely many points of its block. -/
theorem finite_remainder (d : D) {U : Set Space} (hu : IsOpen U) (hd : leaf d ∈ U) :
    (block d \ U).Finite := by
  refine (((isOpen_iff.mp hu).2.1 d hd).image mark).subset ?_
  rintro _ ⟨rfl | ⟨y, hy, rfl⟩, hn⟩
  · exact (hn hd).elim
  · exact ⟨y, ⟨hy, hn⟩, rfl⟩

/-- Each block is compact. -/
theorem compact_block (d : D) : IsCompact (block d) := by
  have ht : Tendsto ((↑) : block d → Space) cofinite (𝓝 (leaf d)) := by
    refine tendsto_nhds.mpr fun U hu hx ↦ ?_
    exact ((finite_remainder d hu hx).preimage Subtype.val_injective.injOn).subset
      fun a ha ↦ ⟨a.property, ha⟩
  have hd : leaf d ∈ block d := Or.inl rfl
  simpa only [Subtype.range_coe, insert_eq_of_mem hd] using
    ht.isCompact_insert_range_of_cofinite

/-- If an open set contains all markers, the missing leaves have no accumulation
point in the usual interval. -/
private theorem finite_missing {V : Set Space} (hv : IsOpen V) (hm : ∀ y, mark y ∈ V) :
    (leaf ⁻¹' V)ᶜ.Finite := by
  by_contra h
  obtain ⟨y, hy⟩ := Set.Infinite.exists_accPt_principal h
  exact (accPt_iff_frequently_nhdsNE.mp hy)
    (eventually_of_mem (hv.2.2 y (hm y)) fun _ hx hn ↦ hn hx)

instance : CompactSpace Space where
  isCompact_univ := by
    classical
    refine isCompact_of_finite_subcover fun U hu hc ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_univ top))
    have ht := (hu i).1 hi
    have hb := ht.isCompact_biUnion (f := block) fun d _ ↦ compact_block d
    obtain ⟨F, hf⟩ := hb.elim_finite_subcover U hu ((subset_univ _).trans hc)
    let V := ⋃ j ∈ insert i F, U j
    have hv : IsOpen V := isOpen_biUnion fun j _ ↦ hu j
    have hm (y : D) : mark y ∈ V := by
      by_cases hy : mark y ∈ U i
      · exact mem_biUnion (Finset.mem_insert_self _ _) hy
      have htag : tag y ∈ tags (U i)ᶜ := ⟨y, hy, rfl⟩
      have hmem : mark y ∈ block (tag y) := Or.inr ⟨y, rfl, rfl⟩
      obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp (hf (mem_biUnion htag hmem))
      exact mem_biUnion (Finset.mem_insert_of_mem hj) hx
    have hfin : Vᶜ.Finite := by
      refine ((finite_missing hv hm).image leaf).subset ?_
      rintro (_ | d | y) hx
      · exact (hx (mem_biUnion (Finset.mem_insert_self _ _) hi)).elim
      · exact ⟨d, hx, rfl⟩
      · exact (hx (hm y)).elim
    obtain ⟨L, hl⟩ := hfin.isCompact.elim_finite_subcover U hu ((subset_univ _).trans hc)
    refine ⟨insert i F ∪ L, fun x _ ↦ ?_⟩
    by_cases hx : x ∈ V
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hx
      exact mem_biUnion (Finset.mem_union_left _ hj) h
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hl hx)
      exact mem_biUnion (Finset.mem_union_right _ hj) h

/-- Outside each neighbourhood of the extra point are countably many missing leaves
and at most finitely many blocks of markers to consider. -/
theorem remainder : ∃ t : Space, ∀ U : Set Space, IsOpen U → t ∈ U →
    ∃ 𝒱 : Set (Set Space), 𝒱.Countable ∧ Uᶜ ⊆ ⋃₀ 𝒱 ∧
      ∀ V ∈ 𝒱, ∃ x : Space, ∀ W : Set Space, IsOpen W → x ∈ W → (V \ W).Countable := by
  refine ⟨top, fun U hu ht ↦ ?_⟩
  let singletonLeaf (d : D) : Set Space := {leaf d}
  refine ⟨block '' tags Uᶜ ∪ singletonLeaf '' (leaf ⁻¹' U)ᶜ,
    ((hu.1 ht).countable.image _).union ((open_leaf hu ⟨_, ht⟩).image _), ?_, ?_⟩
  · rintro (_ | d | y) hx
    · exact (hx ht).elim
    · exact ⟨singletonLeaf d, Or.inr ⟨d, hx, rfl⟩, rfl⟩
    · exact ⟨block (tag y), Or.inl ⟨tag y, ⟨y, hx, rfl⟩, rfl⟩, Or.inr ⟨y, rfl, rfl⟩⟩
  · rintro _ (⟨d, _, rfl⟩ | ⟨d, _, rfl⟩)
    · exact ⟨leaf d, fun _ hw hd ↦ (finite_remainder d hw hd).countable⟩
    · exact ⟨leaf d, fun _ _ _ ↦ (countable_singleton _).mono sdiff_subset⟩

end TopologyByExample.BernsteinCell
