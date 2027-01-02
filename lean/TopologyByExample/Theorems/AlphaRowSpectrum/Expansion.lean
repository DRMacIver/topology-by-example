/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Layers

/-!
# Two independent tests on grouped labels

Combine the bounded multiplicity requirement with an ideal test on
the primary labels. Whole groups see both ideals. The existence of
large partial transversals is governed by the primary labels. The
disjoint subunion test can be prescribed using the other labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open Triple

/-- Test the primary labels in J and the exceptional groups in I. -/
def expand (J I : Set (Set ℕ)) : Set (Set ℕ) :=
  {S | primary ⁻¹' S ∈ J ∧ S ∈ bounded I}

/-- Every infinite subset of L has an infinite subset in I. -/
def TallOn (I : Set (Set ℕ)) (L : Set ℕ) : Prop :=
  ∀ S ⊆ L, S.Infinite → ∃ T ⊆ S, T.Infinite ∧ T ∈ I

variable {I J I' J' : Set (Set ℕ)} {L : Set ℕ}

theorem expand_mono (hj : J ⊆ J') (hi : I ⊆ I') : expand J I ⊆ expand J' I' :=
  fun _ h ↦ ⟨hj h.1, bounded_mono hi h.2⟩

theorem weak_expand (hj : WeakLaw J) (hi : WeakLaw I) : WeakLaw (expand J I) := by
  have hb := weak_bounded hi
  exact ⟨fun h ha ↦ ⟨hj.lower (preimage_mono h) ha.1, hb.lower h ha.2⟩,
    fun ha hc ↦ ⟨hj.union ha.1 hc.1, hb.union ha.2 hc.2⟩,
    fun h ↦ ⟨hj.finite (h.preimage primary_injective.injOn), hb.finite h⟩⟩

theorem primary_whole (L : Set ℕ) : primary ⁻¹' (group ⁻¹' L) = L := by
  ext i
  rw [mem_preimage, mem_preimage, group_primary]

theorem expand_iff (hi : WeakLaw I) :
    group ⁻¹' L ∈ expand J I ↔ L ∈ J ∧ L ∈ I := by
  change primary ⁻¹' _ ∈ J ∧ _ ∈ bounded I ↔ _
  rw [primary_whole, whole_iff hi]

theorem tall_expand (hi : WeakLaw I) (hj : WeakLaw J) (hl : L ∈ J) :
    TallOn (expand J I) (group ⁻¹' L) := by
  intro S hs he
  obtain ⟨T, ht, hf, hh⟩ := thin_groups he
  exact ⟨T, ht, hf, hj.lower ((preimage_mono (ht.trans hs)).trans
    (primary_whole L).subset) hl, bounded_of_injOn hi hh⟩

theorem of_tall_expand (h : Frechet J) (ht : TallOn (expand J I) (group ⁻¹' L)) :
    L ∈ J := by
  by_contra hn
  obtain ⟨S, hs, hi, ho⟩ := h L hn
  have he : primary '' S ⊆ group ⁻¹' L := image_subset_iff.mpr ((primary_whole L).symm ▸ hs)
  obtain ⟨T, hT, ht, hm⟩ := ht _ he (hi.image primary_injective.injOn)
  apply ht
  apply ((ho _ hm.1).image primary).subset
  intro a ha
  obtain ⟨i, hi, rfl⟩ := hT ha
  exact ⟨i, ⟨ha, hi⟩, rfl⟩

theorem subunions_expand (hi : WeakLaw I) (hl : L ∈ I) (hu : SubunionsOn J L) :
    SubunionsOn (expand J I) (group ⁻¹' L) := by
  intro a ha hm hd
  obtain ⟨S, hs, he⟩ := hu (fun i ↦ primary ⁻¹' a i)
    (fun i ↦ (preimage_mono (ha i)).trans (primary_whole L).subset)
    (fun i ↦ (hm i).1) (fun _ _ h ↦ (hd h).preimage primary)
  refine ⟨S, hs, ?_, (weak_bounded hi).lower (iUnion₂_subset fun i _ ↦ ha i) (whole hl)⟩
  simpa only [preimage_iUnion] using he

theorem of_subunions_expand (hi : WeakLaw I) (hj : WeakLaw J)
    (hu : SubunionsOn (expand J I) (group ⁻¹' L)) : L ∈ I := by
  have hm (i) : layer L i ∈ expand J I := by
    refine ⟨?_, bounded_layer hi L i⟩
    rw [primary_layer]
    exact hj.finite finite_empty
  obtain ⟨S, hs, he⟩ := hu _ (layer_subset L) hm (layer_disjoint L)
  exact of_layers hi hs he.2

end TopologyByExample.Alpha.RowSpectrum
