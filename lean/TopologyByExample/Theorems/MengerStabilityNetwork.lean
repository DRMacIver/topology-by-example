/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerStabilityCompactCover

/-!
# Network bounds for images of strategically Menger spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.MengerStability

open CoverGames Cardinals

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  [RegularSpace X] [T2Space Z] {f : X → Y} {g : Y → Z}

/-- A pair of maps out of a regular strategically Menger space. The
injection need only be continuous after precomposition. -/
theorem image_network (h : Wins .point .fin .history X)
    (hf : Continuous f) (hs : Function.Surjective f)
    (hg : Function.Injective g) (hgf : Continuous (g ∘ f)) :
    networkWeight Y ≤ networkWeight Z := by
  have hk := aleph0_le_networkWeight Z
  obtain ⟨C, hc, hcomp, hcov⟩ := image_cover h hk le_rfl hgf
  obtain ⟨N, hn, ht⟩ := exists_network_mk_le_networkWeight Z
  let A (K : Set X) (V : Set Z) := f '' (K ∩ (g ∘ f) ⁻¹' V)
  refine (networkWeight_le_iff hk).mpr ⟨⋃ K ∈ C, A K '' N, ?_,
    union_bound hk hc (fun _ _ ↦ mk_image_le.trans ht)⟩
  intro y U ho hy
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨K, hK, t, htK, he⟩ := hcov x
  let D := K ∩ (f ⁻¹' U)ᶜ
  have hd : IsCompact D := (hcomp K hK).inter_right (ho.preimage hf).isClosed_compl
  have hx : g (f x) ∈ ((g ∘ f) '' D)ᶜ := by
    rintro ⟨u, hu, hu'⟩
    exact hu.2 (show f u ∈ U by rwa [hg hu'])
  obtain ⟨V, hv, hxV, hsub⟩ := hn _ _ (hd.image hgf).isClosed.isOpen_compl hx
  refine ⟨A K V, mem_iUnion₂.mpr ⟨K, hK, mem_image_of_mem _ hv⟩,
    ⟨t, ⟨htK, show (g ∘ f) t ∈ V by rwa [he]⟩, hg he⟩, ?_⟩
  rintro _ ⟨u, hu, rfl⟩
  by_contra hu'
  exact hsub hu.2 ⟨u, ⟨hu.1, hu'⟩, rfl⟩

/-- If compact subsets are finite then even the cardinality of the
image is bounded by its network weight. -/
theorem image_size (h : Wins .point .fin .history X)
    (hfin : ∀ K : Set X, IsCompact K → K.Finite)
    {u : X → Z} (hu : Continuous u) : #(range u) ≤ networkWeight Z := by
  have hk := aleph0_le_networkWeight Z
  obtain ⟨C, hc, ht, hcov⟩ := image_cover h hk le_rfl hu
  have he : range u ⊆ ⋃ K ∈ C, u '' K := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨K, hK, hx⟩ := hcov x
    exact mem_iUnion₂.mpr ⟨K, hK, hx⟩
  exact (mk_le_mk_of_subset he).trans (union_bound hk hc
    fun K hK ↦ ((hfin K (ht K hK)).image u).countable.le_aleph0.trans hk)

end TopologyByExample.MengerStability
