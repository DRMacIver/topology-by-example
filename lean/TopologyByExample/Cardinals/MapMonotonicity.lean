/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Operators
public import TopologyByExample.Cardinals.SparseTwin002

/-!
# Cardinal functions along embeddings and continuous surjections

A continuous map with dense range does not increase density, a dense embedding preserves
cellularity, and open embeddings and embeddings into `T₁` spaces do not decrease `π`-weight and
pseudocharacter respectively. Continuous surjections do not increase the hereditary density or
the hereditary Lindelöf degree. Injections do not decrease cardinality and
surjections do not increase it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

/-- Cardinality is monotone under injections. -/
theorem card_le_of_injective {X Y : Type u} {f : X → Y} (hf : Function.Injective f) :
    card X ≤ card Y :=
  max_le_max_left _ (mk_le_of_injective hf)

/-- Cardinality does not increase under surjections. -/
theorem card_le_of_surjective {X Y : Type u} {f : X → Y} (hf : Function.Surjective f) :
    card Y ≤ card X :=
  max_le_max_left _ (mk_le_of_surjective hf)

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}

/-- Continuous maps with dense range do not increase density. -/
theorem density_le_of_denseRange (hf : Continuous f) (hd : DenseRange f) :
    density Y ≤ density X := by
  rw [density_le_iff (aleph0_le_density X)]
  obtain ⟨D, hD, hDcard⟩ := exists_dense_mk_le_density X
  exact ⟨f '' D, hd.dense_image hf hD, mk_image_le.trans hDcard⟩

/-- Continuous maps with dense range do not increase cellularity. -/
theorem cellularity_le_of_denseRange (hf : Continuous f) (hd : DenseRange f) :
    cellularity Y ≤ cellularity X := by
  rw [cellularity_le_iff (aleph0_le_cellularity X)]
  intro U hopen hdisj
  have hne : ∀ u ∈ U, (f ⁻¹' u).Nonempty := fun u hu ↦
    hd.exists_mem_open (hopen u hu).1 (hopen u hu).2
  have hinj : InjOn (preimage f) U := by
    intro u hu v hv h
    by_contra huv
    obtain ⟨x, hx⟩ := hne u hu
    exact disjoint_left.mp (hdisj hu hv huv) hx (h ▸ hx : x ∈ f ⁻¹' v)
  rw [← mk_image_eq_of_injOn _ _ hinj]
  refine mk_le_cellularity ?_ ?_
  · rintro _ ⟨u, hu, rfl⟩
    exact ⟨(hopen u hu).1.preimage hf, hne u hu⟩
  · rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩ huv
    exact (hdisj hu hv fun h ↦ huv (h ▸ rfl)).preimage f

/-- Dense embeddings preserve cellularity. -/
theorem cellularity_eq_of_isDenseEmbedding (hf : IsEmbedding f) (hd : DenseRange f) :
    cellularity X = cellularity Y := by
  refine le_antisymm ?_ (cellularity_le_of_denseRange hf.continuous hd)
  rw [cellularity_le_iff (aleph0_le_cellularity Y)]
  intro U hopen hdisj
  choose! V hV hVU using fun u hu ↦ hf.isInducing.isOpen_iff.mp (hopen u hu).1
  have hinj : InjOn V U := fun u hu v hv h ↦ by rw [← hVU u hu, ← hVU v hv, h]
  rw [← mk_image_eq_of_injOn _ _ hinj]
  refine mk_le_cellularity ?_ ?_
  · rintro _ ⟨u, hu, rfl⟩
    obtain ⟨x, hx⟩ := (hopen u hu).2
    exact ⟨hV u hu, f x, by rwa [← mem_preimage, hVU u hu]⟩
  · rintro _ ⟨u, hu, rfl⟩ _ ⟨v, hv, rfl⟩ huv
    refine disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp fun hne ↦ ?_)
    obtain ⟨x, hxu, hxv⟩ := hd.exists_mem_open ((hV u hu).inter (hV v hv)) hne
    rw [← mem_preimage, hVU u hu] at hxu
    rw [← mem_preimage, hVU v hv] at hxv
    exact disjoint_left.mp (hdisj hu hv fun h ↦ huv (h ▸ rfl)) hxu hxv

/-- `π`-weight is monotone under open embeddings. -/
theorem piWeight_le_of_isOpenEmbedding (hf : IsOpenEmbedding f) : piWeight X ≤ piWeight Y := by
  rw [piWeight_le_iff (aleph0_le_piWeight Y)]
  obtain ⟨B, hB, hcard⟩ := exists_piBase_mk_le_piWeight Y
  refine ⟨preimage f '' {b ∈ B | b ⊆ range f}, ⟨?_, ?_⟩,
    mk_image_le.trans ((mk_le_mk_of_subset (sep_subset _ _)).trans hcard)⟩
  · rintro _ ⟨b, ⟨hb, hr⟩, rfl⟩
    exact ⟨(hB.1 b hb).1.preimage hf.continuous, (hB.1 b hb).2.preimage' hr⟩
  · intro U hU hne
    obtain ⟨b, hb, hbU⟩ := hB.2 _ (hf.isOpenMap U hU) (hne.image f)
    exact ⟨_, ⟨b, ⟨hb, hbU.trans (image_subset_range f U)⟩, rfl⟩,
      (preimage_mono hbU).trans (preimage_image_eq U hf.injective).subset⟩

/-- Pseudocharacter is monotone under embeddings into `T₁` spaces. -/
theorem pseudocharacter_le_of_isEmbedding [T1Space Y] (hf : IsEmbedding f) :
    pseudocharacter X ≤ pseudocharacter Y := by
  refine max_le_max_left _ (ciSup_le' fun x ↦ ?_)
  refine le_trans ?_ (le_ciSup (f := localPseudocharacter Y) bddAbove_of_small (f x))
  obtain ⟨U, ho, hU, hcard⟩ := csInf_mem (s := {κ : Cardinal.{u} | ∃ U : Set (Set Y),
    (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {f x} ∧ #U = κ})
    ⟨_, {u | IsOpen u ∧ f x ∈ u}, fun _ h ↦ h.1, by
      refine subset_antisymm (fun y hy ↦ ?_) (by rintro _ rfl u hu; exact hu.2)
      by_contra hne
      exact hy {y}ᶜ ⟨isOpen_compl_singleton, fun h ↦ hne h.symm⟩ rfl, rfl⟩
  calc
    localPseudocharacter X x ≤ #(preimage f '' U) := by
      refine csInf_le (OrderBot.bddBelow _) ⟨_, ?_, ?_, rfl⟩
      · rintro _ ⟨u, hu, rfl⟩
        exact (ho u hu).preimage hf.continuous
      · rw [sInter_image, ← preimage_sInter, hU]
        ext z
        exact hf.injective.eq_iff
    _ ≤ #U := mk_image_le
    _ = localPseudocharacter Y (f x) := hcard

/-- Continuous surjections do not increase hereditary density. -/
theorem hereditaryDensity_le_of_continuous_surjective (hf : Continuous f)
    (hsurj : Function.Surjective f) : hereditaryDensity Y ≤ hereditaryDensity X := by
  rw [hereditaryDensity_le_iff (aleph0_le_hereditaryDensity X)]
  exact fun S ↦ (density_le_of_continuous_surjective (hf.restrictPreimage (s := S))
    (S.restrictPreimage_surjective hsurj)).trans (density_subspace_le_hereditaryDensity _)

/-- Continuous surjections do not increase hereditary Lindelöf degree. -/
theorem hereditaryLindelof_le_of_continuous_surjective (hf : Continuous f)
    (hsurj : Function.Surjective f) : hereditaryLindelof Y ≤ hereditaryLindelof X := by
  rw [hereditaryLindelof_le_iff (aleph0_le_hereditaryLindelof X)]
  exact fun S ↦ (lindelofDegree_le_of_continuous_surjective (hf.restrictPreimage (s := S))
    (S.restrictPreimage_surjective hsurj)).trans (lindelofDegree_subspace_le_hereditaryLindelof _)

end TopologyByExample.Cardinals
