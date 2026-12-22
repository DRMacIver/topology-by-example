/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Operators
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# Cardinal functions along embeddings and surjections

The monotonicity laws that go through a map rather than a subspace. Embeddings bound the
cardinality, character and pseudocharacter of the source. Closed embeddings bound its
Lindelöf degree and open embeddings its `π`-weight. A continuous map with dense range bounds the
density of the target, and a dense embedding preserves cellularity. Continuous surjections do not
increase cardinality, hereditary density or hereditary Lindelöf degree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal Function Set TopologicalSpace Topology

namespace TopologyByExample.Cardinals

universe u

/-! ### Cardinality -/

/-- Cardinality is monotone under injections. -/
theorem card_le_of_injective {X Y : Type u} {f : X → Y} (hf : Injective f) : card X ≤ card Y :=
  max_le_max_left _ (mk_le_of_injective hf)

/-- Cardinality does not increase under surjections. -/
theorem card_le_of_surjective {X Y : Type u} {f : X → Y} (hf : Surjective f) : card Y ≤ card X :=
  max_le_max_left _ (mk_le_of_surjective hf)

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-! ### Embeddings -/

/-- Character is monotone under embeddings. -/
theorem character_le_of_isEmbedding (hf : IsEmbedding f) : character X ≤ character Y :=
  (character_homeomorph hf.toHomeomorph).trans_le (character_subtype_le (range f))

/-- Pseudocharacter is monotone under embeddings into a `T₁` space. -/
theorem pseudocharacter_le_of_isEmbedding [T1Space Y] (hf : IsEmbedding f) :
    pseudocharacter X ≤ pseudocharacter Y := by
  refine max_le (aleph0_le_pseudocharacter Y) (ciSup_le' fun x ↦ ?_)
  obtain ⟨U, hopen, hinter, hcard⟩ := csInf_mem
    (s := {κ : Cardinal.{u} | ∃ U : Set (Set Y), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {f x} ∧ #U = κ})
    ⟨_, compl '' (singleton '' {f x}ᶜ), by
      rintro _ ⟨_, ⟨y, -, rfl⟩, rfl⟩
      exact isClosed_singleton.isOpen_compl, by
      ext y
      simp only [sInter_image, mem_iInter, mem_image, mem_compl_iff, mem_singleton_iff]
      exact ⟨fun h ↦ by_contra fun hy ↦ h {y} ⟨y, hy, rfl⟩ rfl, by
        rintro rfl _ ⟨z, hz, rfl⟩ rfl
        exact hz rfl⟩, rfl⟩
  have hinter' : ⋂₀ (preimage f '' U) = {x} := by
    rw [sInter_image, ← preimage_iInter₂, ← sInter_eq_biInter, hinter]
    ext z
    exact hf.injective.eq_iff
  have hle : localPseudocharacter X x ≤ #(preimage f '' U) :=
    csInf_le (OrderBot.bddBelow _) ⟨_, by
      rintro _ ⟨u, hu, rfl⟩
      exact (hopen u hu).preimage hf.continuous, hinter', rfl⟩
  calc
    localPseudocharacter X x ≤ #(preimage f '' U) := hle
    _ ≤ #U := mk_image_le
    _ = localPseudocharacter Y (f x) := hcard
    _ ≤ ⨆ y, localPseudocharacter Y y := le_ciSup bddAbove_of_small (f x)
    _ ≤ pseudocharacter Y := le_max_right _ _

/-- Lindelöf degree is monotone under closed embeddings. -/
theorem lindelofDegree_le_of_isClosedEmbedding (hf : IsClosedEmbedding f) :
    lindelofDegree X ≤ lindelofDegree Y := by
  rw [lindelofDegree_le_iff (aleph0_le_lindelofDegree Y)]
  intro U hopen hcov
  choose! V hV hVU using fun u hu ↦ hf.isInducing.isOpen_iff.mp (hopen u hu)
  obtain ⟨W, hW, hWcard, hWcov⟩ := exists_subcover_mk_le_lindelofDegree
    (U := insert (range f)ᶜ (V '' U))
    (by
      rintro _ (rfl | ⟨u, hu, rfl⟩)
      exacts [hf.isClosed_range.isOpen_compl, hV u hu])
    (by
      refine eq_univ_iff_forall.mpr fun y ↦ ?_
      by_cases hy : y ∈ range f
      · obtain ⟨x, rfl⟩ := hy
        obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hcov.symm ▸ mem_univ x)
        exact ⟨V u, .inr ⟨u, hu, rfl⟩, by rwa [← mem_preimage, hVU u hu]⟩
      · exact ⟨_, .inl rfl, hy⟩)
  refine ⟨preimage f '' W ∩ U, inter_subset_right,
    (mk_le_mk_of_subset inter_subset_left).trans (mk_image_le.trans hWcard),
    eq_univ_iff_forall.mpr fun x ↦ ?_⟩
  obtain ⟨w, hw, hx⟩ := mem_sUnion.mp (hWcov.symm ▸ mem_univ (f x))
  rcases hW hw with rfl | ⟨u, hu, rfl⟩
  · exact absurd (mem_range_self x) hx
  · exact ⟨u, ⟨⟨V u, hw, hVU u hu⟩, hu⟩, by rwa [← hVU u hu]⟩

/-- `π`-weight is monotone under open embeddings. -/
theorem piWeight_le_of_isOpenEmbedding (hf : IsOpenEmbedding f) : piWeight X ≤ piWeight Y := by
  rw [piWeight_le_iff (aleph0_le_piWeight Y)]
  obtain ⟨B, ⟨hB, hbase⟩, hcard⟩ := exists_piBase_mk_le_piWeight Y
  refine ⟨preimage f '' {b ∈ B | b ⊆ range f}, ⟨?_, fun U hU hne ↦ ?_⟩,
    mk_image_le.trans ((mk_le_mk_of_subset (sep_subset _ _)).trans hcard)⟩
  · rintro _ ⟨b, ⟨hb, hsub⟩, rfl⟩
    exact ⟨(hB b hb).1.preimage hf.continuous, (hB b hb).2.preimage' hsub⟩
  · obtain ⟨b, hb, hsub⟩ := hbase _ (hf.isOpenMap U hU) (hne.image f)
    exact ⟨_, ⟨b, ⟨hb, hsub.trans (image_subset_range f U)⟩, rfl⟩,
      (preimage_mono hsub).trans (preimage_image_eq U hf.injective).subset⟩

/-! ### Dense maps -/

/-- A continuous map with dense range does not increase density. -/
theorem density_le_of_denseRange (hf : Continuous f) (hd : DenseRange f) :
    density Y ≤ density X := by
  rw [density_le_iff (aleph0_le_density X)]
  obtain ⟨D, hD, hcard⟩ := exists_dense_mk_le_density X
  exact ⟨f '' D, hd.dense_image hf hD, mk_image_le.trans hcard⟩

/-- A dense embedding preserves cellularity. -/
theorem cellularity_eq_of_isDenseEmbedding (hf : IsEmbedding f) (hd : DenseRange f) :
    cellularity X = cellularity Y :=
  (cellularity_homeomorph hf.toHomeomorph).trans (cellularity_dense_subtype hd)

/-! ### Continuous surjections -/

/-- Hereditary density does not increase under continuous surjections. -/
theorem hereditaryDensity_le_of_continuous_surjective (hf : Continuous f) (hsurj : Surjective f) :
    hereditaryDensity Y ≤ hereditaryDensity X := by
  rw [hereditaryDensity_le_iff (aleph0_le_hereditaryDensity X)]
  exact fun S ↦ (density_le_of_continuous_surjective hf.restrictPreimage
    (S.restrictPreimage_surjective hsurj)).trans (density_subspace_le_hereditaryDensity _)

/-- Hereditary Lindelöf degree does not increase under continuous surjections. -/
theorem hereditaryLindelof_le_of_continuous_surjective (hf : Continuous f)
    (hsurj : Surjective f) : hereditaryLindelof Y ≤ hereditaryLindelof X := by
  rw [hereditaryLindelof_le_iff (aleph0_le_hereditaryLindelof X)]
  exact fun S ↦ (lindelofDegree_le_of_continuous_surjective hf.restrictPreimage
    (S.restrictPreimage_surjective hsurj)).trans (lindelofDegree_subspace_le_hereditaryLindelof _)

end TopologyByExample.Cardinals
