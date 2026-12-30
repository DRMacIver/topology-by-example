/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Rectangles

/-!
# Weak Lindelöfness from dense vertical sections

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

variable {K Y X : Type} [TopologicalSpace K] [TopologicalSpace Y] [TopologicalSpace X]
    {e : X → K × Y}

omit [TopologicalSpace X] in
/-- If each vertical section is dense, any cover by open rectangles
can be thinned so that the selected rectangles still have dense sections. -/
theorem thin_rectangles (hk : LindelofGDeltaModification K)
    (hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hd : ∀ k : K, Dense {y | (k, y) ∈ range e})
    {U : X → Set K} {V : X → Set Y} (hu : ∀ i, IsOpen (U i)) (hv : ∀ i, IsOpen (V i))
    (hx : ∀ x, e x ∈ U x ×ˢ V x) :
    ∃ S : Set X, S.Countable ∧ ∀ k, Dense {y | ∃ i ∈ S, k ∈ U i ∧ y ∈ V i} := by
  have h (k : K) : Dense (⋃ i : {i | k ∈ U i}, V i.val) := by
    refine (hd k).mono ?_
    rintro y ⟨x, he⟩
    have hh := hx x
    rw [he] at hh
    exact mem_iUnion.mpr ⟨⟨x, hh.1⟩, hh.2⟩
  choose S G hs hg hm hsub hd' using fun k ↦ thin_section hy U V hu hv k (h k)
  let A (k : K) := (GDeltaModification.val : GDeltaModification K → K) ⁻¹' G k
  have hc : univ ⊆ ⋃ k, A k := fun x _ ↦ mem_iUnion.mpr ⟨x.val, hm _⟩
  obtain ⟨T, ht, hc'⟩ := isLindelof_univ.elim_countable_subcover A
    (fun k ↦ GDeltaModification.isOpen_preimage (hg k)) hc
  refine ⟨⋃ k ∈ T, S k, ht.biUnion (fun k _ ↦ hs k), fun k ↦ ?_⟩
  obtain ⟨l, hl, hkl⟩ := mem_iUnion₂.mp (hc' (mem_univ (GDeltaModification.mk k)))
  refine (hd' l).mono fun y hy ↦ ?_
  obtain ⟨i, hi, hv⟩ := mem_iUnion₂.mp hy
  exact ⟨i, mem_iUnion₂.mpr ⟨l, hl, hi⟩, hsub l i hi hkl, hv⟩

theorem weak_dense_sections (hk : LindelofGDeltaModification K)
    (hy : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hd : ∀ k : K, Dense {y | (k, y) ∈ range e}) (he : IsInducing e) :
    WeaklyLindelofSpace X := by
  constructor
  intro C ho hc
  have ex (x : X) : ∃ (W : Set X) (U : Set K) (V : Set Y), W ∈ C ∧
      IsOpen U ∧ IsOpen V ∧ e x ∈ U ×ˢ V ∧ e ⁻¹' (U ×ˢ V) ⊆ W := by
    obtain ⟨W, hw, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ C)
    obtain ⟨B, hb, rfl⟩ := he.isOpen_iff.mp (ho W hw)
    obtain ⟨U, V, hu, hv, hak, hay, hs⟩ := isOpen_prod_iff.mp hb _ _ hx
    exact ⟨_, U, V, hw, hu, hv, ⟨hak, hay⟩, preimage_mono hs⟩
  choose W U V hw hu hv hx hsub using ex
  obtain ⟨S, hs, ht⟩ := thin_rectangles hk hy hd hu hv hx
  refine ⟨W '' S, image_subset_iff.mpr fun i _ ↦ hw i, hs.image _,
    dense_iff_inter_open.mpr fun O hO ↦ ?_⟩
  obtain ⟨B, hb, rfl⟩ := he.isOpen_iff.mp hO
  rintro ⟨x, hx⟩
  let k := (e x).1
  let F : Y → K × Y := fun y ↦ (k, y)
  have hF : Continuous F := continuous_const.prodMk continuous_id
  obtain ⟨y, hy, i, hi, hk, hiy⟩ := dense_iff_inter_open.mp (ht k) _
    (hb.preimage hF) ⟨(e x).2, hx⟩
  obtain ⟨z, ⟨hz, hzi⟩, a, ha⟩ := dense_iff_inter_open.mp (hd k) _
    ((hb.preimage hF).inter (hv i)) ⟨y, hy, hiy⟩
  exact ⟨a, show e a ∈ B by rwa [ha], mem_sUnion.mpr
    ⟨W i, mem_image_of_mem _ hi, hsub i (show e a ∈ U i ×ˢ V i by rw [ha]; exact ⟨hk, hzi⟩)⟩⟩

end

end TopologyByExample.StarUltrafilters
