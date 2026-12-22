/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle019
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Spaces.FewMapsLimits
import all TopologyByExample.Spaces.LeafBundle019

/-!
# Compact sets in the plane with paired blocks

Every nonempty open set of the space contains an infinite closed discrete set, consisting of
points of one block with a common parent. So no compact set has interior.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.PairedPlane

open FewMapsLimits Space

/-- Children of one point are closed in the space when their letters are not in the ultrafilter. -/
private theorem isClosed_children (s : Site) (x : ℕ) {A : Set Kannan.D} {T : Set ℕ}
    (hA : ∀ᶠ d in (u (kind s) x : Filter Kannan.D), d ∉ A) (hT : T ⊆ child x '' A) :
    IsClosed (tag s '' T) := by
  have child_eq {y z : ℕ} {d e : Kannan.D} (h : child y d = child z e) : y = z ∧ d = e :=
    Prod.mk.inj (splitPoint.symm.injective h)
  have hl (y : ℕ) : Large (kind s) Tᶜ y := by
    by_cases hy : y = x
    · subst y
      filter_upwards [hA] with d hd h
      obtain ⟨e, he, h'⟩ := hT h
      exact hd ((child_eq h').2 ▸ he)
    · refine Eventually.of_forall fun d h ↦ ?_
      obtain ⟨e, -, h'⟩ := hT h
      exact hy (child_eq h').1.symm
  have he : tag s ⁻¹' (tag s '' T)ᶜ = Tᶜ := by
    rw [preimage_compl, preimage_image_eq _ (tag_inj s)]
  have hn (t : Site) (ht : t ≠ s) (n : ℕ) : tag t n ∈ (tag s '' T)ᶜ := by
    rintro ⟨m, -, h⟩
    exact ht (tag.inj h).1.symm
  refine isOpen_compl_iff.mp (op.mpr ⟨?_, fun t ↦ ?_, fun t _ ↦ ?_⟩)
  · rw [show base ⁻¹' (tag s '' T)ᶜ = univ by ext; simp]
    exact isOpen_univ
  · by_cases ht : t = s
    · subst t
      rw [he]
      exact ⟨fun y _ ↦ hl y, fun _ ↦ Eventually.of_forall hl⟩
    · exact FewMapsLimits.opens_of_all (hn t ht)
  · by_cases ht : t = s
    · subst t
      rw [he]
      obtain ⟨d, hd⟩ := (hl x).exists
      exact ⟨_, hd⟩
    · exact ⟨0, hn t ht 0⟩

/-- A nonempty open set meets one of the blocks. -/
private theorem exists_block {U : Set Space} (hu : IsOpen U) (hne : U.Nonempty) :
    ∃ s n, tag s n ∈ U := by
  obtain ⟨p | ⟨s, n⟩, h⟩ := hne
  · have hd : DenseRange lo := Rat.denseRange_cast.prodMap Rat.denseRange_cast
    obtain ⟨s, hs⟩ := hd.exists_mem_open (op.mp hu).plane ⟨p, h⟩
    obtain ⟨n, hn⟩ := (op.mp hu).touch s (.inl hs)
    exact ⟨s, n, hn⟩
  · exact ⟨s, n, h⟩

/-- An infinite set has an infinite subset that is not in a given ultrafilter. -/
private theorem exists_small {A : Set Kannan.D} (hA : A.Infinite) (F : Ultrafilter Kannan.D) :
    ∃ B ⊆ A, B.Infinite ∧ B ∉ F := by
  let e := hA.natEmbedding
  let g (b n : ℕ) : Kannan.D := e (2 * n + b)
  have hg (b : ℕ) : Injective (g b) := fun m n h ↦ by
    have := e.injective (Subtype.ext h)
    omega
  have hs (b : ℕ) : range (g b) ⊆ A := by
    rintro _ ⟨n, rfl⟩
    exact (e _).property
  by_cases h : range (g 0) ∈ F
  · refine ⟨range (g 1), hs 1, infinite_range_of_injective (hg 1), fun h' ↦ ?_⟩
    obtain ⟨_, ⟨m, rfl⟩, n, hn⟩ := F.nonempty_of_mem (inter_mem h h')
    have := e.injective (Subtype.ext hn)
    omega
  · exact ⟨range (g 0), hs 0, infinite_range_of_injective (hg 0), h⟩

/-- No compact subset of the space has an interior point. -/
instance nowhereLocallyCompact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hK ↦ not_nonempty_iff_eq_empty.mp fun hne ↦ ?_⟩
  obtain ⟨s, x, hx⟩ := exists_block isOpen_interior hne
  have hl := ((op.mp isOpen_interior).block s).inside x hx
  have hi : {d | child x d ∈ tag s ⁻¹' interior K}.Infinite := fun hf ↦ by
    obtain ⟨d, hd, hd'⟩ := (hl.and (free _ _ hf.compl_mem_cofinite)).exists
    exact hd' hd
  obtain ⟨B, hB, hinf, hsmall⟩ := exists_small hi (u (kind s) x)
  have hB' : ∀ᶠ d in (u (kind s) x : Filter Kannan.D), d ∉ B :=
    Ultrafilter.compl_mem_iff_notMem.mpr hsmall
  let S := tag s '' (child x '' B)
  have hS : S.Infinite := (hinf.image (child_inj x).injOn).image (tag_inj s).injOn
  have hSK : S ⊆ K := by
    rintro _ ⟨_, ⟨d, hd, rfl⟩, rfl⟩
    exact interior_subset (hB hd)
  obtain ⟨y, -, hy⟩ := hS.exists_accPt_of_subset_isCompact hK hSK
  have hc : IsClosed (S \ {y}) := by
    have : S \ {y} = tag s '' (child x '' B ∩ {n | tag s n ≠ y}) := by
      ext z
      constructor
      · rintro ⟨⟨n, hn, rfl⟩, h⟩
        exact ⟨n, ⟨hn, h⟩, rfl⟩
      · rintro ⟨n, ⟨hn, h⟩, rfl⟩
        exact ⟨⟨n, hn, rfl⟩, h⟩
    rw [this]
    exact isClosed_children s x hB' inter_subset_left
  have := accPt_principal_iff_clusterPt.mp hy
  exact (hc.closure_eq ▸ mem_closure_iff_clusterPt.mpr this).2 rfl

end TopologyByExample.PairedPlane
