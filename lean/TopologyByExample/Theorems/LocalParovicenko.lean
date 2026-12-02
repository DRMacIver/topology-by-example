/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParovicenkoCH
public import TopologyByExample.Theorems.SpecialPoints

/-!
# Local forms of the Parovičenko interior condition

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.SpecialPoints

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A G-delta through a P-point is a neighborhood of that point. -/
theorem IsPPoint.mem_nhds_of_isGδ {p : X} (hp : IsPPoint p) {S : Set X}
    (hS : IsGδ S) (hpS : p ∈ S) : S ∈ 𝓝 p := by
  let : CountableInterFilter (𝓝 p) := hp
  obtain ⟨U, hU, he⟩ := isGδ_iff_eq_iInter_nat.mp hS
  rw [he] at hpS ⊢
  exact countable_iInter_mem.mpr fun n ↦ (hU n).mem_nhds (mem_iInter.mp hpS n)

/-- The P-point property passes to any subspace containing the point. -/
theorem IsPPoint.of_isInducing {f : X → Y} (hf : IsInducing f) {p : X}
    (hp : IsPPoint (f p)) : IsPPoint p := by
  let : CountableInterFilter (𝓝 (f p)) := hp
  change CountableInterFilter (𝓝 p)
  rw [hf.nhds_eq_comap]
  infer_instance

end TopologyByExample.SpecialPoints
namespace TopologyByExample.ClopenPatterns

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings carry G-delta sets to G-delta sets. -/
theorem isGδ_image_of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    {S : Set X} (hS : IsGδ S) : IsGδ (f '' S) := by
  obtain ⟨U, hU, he⟩ := isGδ_iff_eq_iInter_nat.mp hS
  have hei : f '' S = ⋂ n, f '' U n := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact mem_iInter.mpr fun n ↦ mem_image_of_mem f (mem_iInter.mp (he ▸ hx) n)
    · intro hy
      obtain ⟨x, _, hxy⟩ := mem_iInter.mp hy 0
      refine ⟨x, ?_, hxy⟩
      rw [he]
      apply mem_iInter.mpr
      intro n
      obtain ⟨z, hz, hzy⟩ := mem_iInter.mp hy n
      have hzx : z = x := hf.injective (hzy.trans hxy.symm)
      exact hzx ▸ hz
  rw [hei]
  exact IsGδ.iInter_of_isOpen fun n ↦ hf.isOpenMap _ (hU n)

/-- The infinite-interior G-delta condition passes to open subspaces. -/
theorem InfiniteGdeltaInterior.of_isOpenEmbedding {f : X → Y} (hf : IsOpenEmbedding f)
    (hY : InfiniteGdeltaInterior Y) : InfiniteGdeltaInterior X := by
  intro S hS hn
  have hi := hY (f '' S) (isGδ_image_of_isOpenEmbedding hf hS) (hn.image f)
  have hs : interior (f '' S) ⊆ f '' interior S := by
    intro y hy
    obtain ⟨x, _, rfl⟩ := interior_subset hy
    refine ⟨x, ?_, rfl⟩
    have hm := preimage_interior_subset_interior_preimage hf.continuous hy
    simpa only [preimage_image_eq _ hf.injective] using hm
  exact (hi.mono hs).of_image

/-- An open embedding transfers an infinite interior into the ambient interior. -/
theorem InfiniteGdeltaInterior.interior_of_openEmbedding {f : X → Y}
    (hf : IsOpenEmbedding f) (hX : InfiniteGdeltaInterior X) {S : Set Y}
    (hS : IsGδ S) (hn : (f ⁻¹' S).Nonempty) : (interior S).Infinite := by
  have hi := hX (f ⁻¹' S) (hS.preimage hf.continuous) hn
  apply (hi.image hf.injective.injOn).mono
  exact (hf.isOpenMap.image_interior_subset _).trans (interior_mono (image_preimage_subset f S))

/-- A space with local Parovičenko neighborhoods away from a P-point has the
infinite-interior property when that point has infinite neighborhoods. -/
theorem infiniteGdeltaInterior_of_local {p : X} (hp : SpecialPoints.IsPPoint p)
    (hinf : ∀ O : Set X, O ∈ 𝓝 p → O.Infinite)
    (hloc : ∀ x : X, x ≠ p → ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
      IsOpenEmbedding f ∧ InfiniteGdeltaInterior Y ∧ x ∈ range f) : InfiniteGdeltaInterior X := by
  intro S hS hn
  obtain ⟨x, hx⟩ := hn
  by_cases hxp : x = p
  · subst x
    exact hinf (interior S) (interior_mem_nhds.mpr (hp.mem_nhds_of_isGδ hS hx))
  · obtain ⟨Y, _, f, hf, hY, y, hy⟩ := hloc x hxp
    apply hY.interior_of_openEmbedding hf hS
    exact ⟨y, by change f y ∈ S; rw [hy]; exact hx⟩

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- The weight upper bound passes to any induced subspace. -/
theorem WeightAtMost.of_isInducing {κ : Cardinal} {f : X → Y}
    (hf : IsInducing f) (hY : WeightAtMost Y κ) : WeightAtMost X κ := by
  obtain ⟨B, hB, hc⟩ := hY
  exact ⟨(preimage f) '' B, hf.isTopologicalBasis hB, mk_image_le.trans hc⟩

end TopologyByExample.ClopenPatterns
