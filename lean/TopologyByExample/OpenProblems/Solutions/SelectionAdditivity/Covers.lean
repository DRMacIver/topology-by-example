/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.SelectionCovers
public import Mathlib.Topology.Constructions

/-!
# Moving open `γ`- and `ω`-covers along maps

This file collects the cover-level facts used to transfer the selection properties
`S_fin(Γ, Ω)` and `S₁(Γ, Ω)` between a space and its subspaces.

For a closed embedding `f : C → Z`, an open set `V` of `C` extends to the open set
`closedExtend f V = f '' V ∪ (range f)ᶜ` of `Z`; this extension is injective, recovers `V` as
its preimage, and carries open `γ`-covers of `C` to open `γ`-covers of `Z`.

In the other direction, the preimages of the members of an open `ω`-cover of `Z` under a
continuous map `f : C → Z` form an open `ω`-cover of `C`, as long as no member contains the
whole range of `f`; and the same holds for open `γ`-covers.

## Main results

* `TopologyByExample.SelectionPrinciples.mem_omegaCovers_of_finite_subset`: an open family that
  omits the whole space and contains a superset of every finite set is an open `ω`-cover.
* `TopologyByExample.SelectionPrinciples.image_closedExtend_mem_gammaCovers`: extension along a
  closed embedding preserves open `γ`-covers.
* `TopologyByExample.SelectionPrinciples.image_preimage_mem_omegaCovers` and
  `TopologyByExample.SelectionPrinciples.image_preimage_mem_gammaCovers`: continuous preimages of
  open `ω`- and `γ`-covers.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.SelectionPrinciples

variable {C Z : Type*}

/-! ### Extension along a closed embedding -/

/-- The extension of a set `V ⊆ C` along `f : C → Z`: the image of `V` together with everything
outside the range of `f`. For a closed embedding this is the largest open set of `Z` whose
preimage is `V`, when `V` is open. -/
def closedExtend (f : C → Z) (V : Set C) : Set Z :=
  f '' V ∪ (range f)ᶜ

/-- The preimage of an extension along an injective map is the original set. -/
theorem preimage_closedExtend {f : C → Z} (hf : Injective f) (V : Set C) :
    f ⁻¹' closedExtend f V = V := by
  ext c
  simp [closedExtend, hf.mem_set_image]

/-- Extension along an injective map is injective. -/
theorem closedExtend_injective {f : C → Z} (hf : Injective f) : Injective (closedExtend f) :=
  fun V W h => by rw [← preimage_closedExtend hf V, h, preimage_closedExtend hf W]

/-- An extension along an injective map is the whole space only when the set is. -/
theorem closedExtend_eq_univ_iff {f : C → Z} (hf : Injective f) {V : Set C} :
    closedExtend f V = univ ↔ V = univ := by
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rw [← preimage_closedExtend hf V, h, preimage_univ]
  · subst h
    simp [closedExtend]

variable [TopologicalSpace C] [TopologicalSpace Z]

/-- Extension along a closed embedding preserves openness. -/
theorem isOpen_closedExtend {f : C → Z} (hf : IsClosedEmbedding f) {V : Set C}
    (hV : IsOpen V) : IsOpen (closedExtend f V) := by
  obtain ⟨W, hW, rfl⟩ := hf.isInducing.isOpen_iff.mp hV
  have : closedExtend f (f ⁻¹' W) = W ∪ (range f)ᶜ := by
    ext z
    by_cases hz : z ∈ range f
    · obtain ⟨c, rfl⟩ := hz
      simp [closedExtend, hf.injective.mem_set_image]
    · have : z ∉ f '' (f ⁻¹' W) := fun h => hz (image_subset_range _ _ h)
      simp [closedExtend, hz, this]
  rw [this]
  exact hW.union hf.isClosed_range.isOpen_compl

/-- Extension along a closed embedding carries open `γ`-covers to open `γ`-covers. -/
theorem image_closedExtend_mem_gammaCovers {f : C → Z} (hf : IsClosedEmbedding f)
    {𝒰 : Set (Set C)} (h𝒰 : 𝒰 ∈ gammaCovers C) : closedExtend f '' 𝒰 ∈ gammaCovers Z := by
  obtain ⟨hopen, hgam⟩ := h𝒰
  have hcov : IsCover (closedExtend f '' 𝒰) :=
    { nonempty := hopen.nonempty.image _
      covers := fun z => by
        by_cases hz : z ∈ range f
        · obtain ⟨c, rfl⟩ := hz
          obtain ⟨V, hV, hcV⟩ := hopen.covers c
          exact ⟨_, mem_image_of_mem _ hV, Or.inl (mem_image_of_mem f hcV)⟩
        · obtain ⟨V, hV⟩ := hopen.nonempty
          exact ⟨_, mem_image_of_mem _ hV, Or.inr hz⟩
      not_univ := by
        rintro ⟨V, hV, hVu⟩
        exact hopen.not_univ ((closedExtend_eq_univ_iff hf.injective).1 hVu ▸ hV) }
  refine ⟨⟨hcov, ?_⟩, ⟨hcov, ?_, fun z => ?_⟩⟩
  · rintro _ ⟨V, hV, rfl⟩
    exact isOpen_closedExtend hf (hopen.isOpen V hV)
  · exact hgam.infinite.image (closedExtend_injective hf.injective).injOn
  · by_cases hz : z ∈ range f
    · obtain ⟨c, rfl⟩ := hz
      refine ((hgam.finite_missing c).image (closedExtend f)).subset ?_
      rintro _ ⟨⟨V, hV, rfl⟩, hzV⟩
      exact ⟨V, ⟨hV, fun hc => hzV (Or.inl (mem_image_of_mem f hc))⟩, rfl⟩
    · refine finite_empty.subset ?_
      rintro _ ⟨⟨V, -, rfl⟩, hzV⟩
      exact hzV (Or.inr hz)

/-! ### Continuous preimages -/

/-- An open family that omits the whole space and contains a superset of every finite set is an
open `ω`-cover. -/
theorem mem_omegaCovers_of_finite_subset {𝒰 : Set (Set Z)} (hopen : ∀ U ∈ 𝒰, IsOpen U)
    (huniv : univ ∉ 𝒰) (hfin : ∀ F : Finset Z, ∃ U ∈ 𝒰, (↑F : Set Z) ⊆ U) :
    𝒰 ∈ omegaCovers Z := by
  classical
  have hcov : IsCover 𝒰 :=
    { nonempty := by
        obtain ⟨U, hU, -⟩ := hfin ∅
        exact ⟨U, hU⟩
      covers := fun z => by
        obtain ⟨U, hU, hzU⟩ := hfin {z}
        exact ⟨U, hU, hzU (by simp)⟩
      not_univ := huniv }
  exact ⟨⟨hcov, hopen⟩, ⟨hcov, hfin⟩⟩


/-- The preimages, under a continuous map, of the members of an open `ω`-cover form an open
`ω`-cover, provided that no member contains the whole range of the map. -/
theorem image_preimage_mem_omegaCovers {f : C → Z} (hf : Continuous f) {𝒲 : Set (Set Z)}
    (h𝒲 : 𝒲 ∈ omegaCovers Z) (hne : ∀ W ∈ 𝒲, f ⁻¹' W ≠ univ) :
    (f ⁻¹' ·) '' 𝒲 ∈ omegaCovers C := by
  classical
  refine mem_omegaCovers_of_finite_subset ?_ ?_ fun F => ?_
  · rintro _ ⟨W, hW, rfl⟩
    exact (h𝒲.1.isOpen W hW).preimage hf
  · rintro ⟨W, hW, hWu⟩
    exact hne W hW hWu
  · obtain ⟨W, hW, hFW⟩ := h𝒲.2.finite_subset (F.image f)
    exact ⟨_, mem_image_of_mem _ hW, fun c hc => hFW (by simpa using Finset.mem_image_of_mem f hc)⟩

/-- The preimages, under a continuous map, of the members of an open `γ`-cover form an open
`γ`-cover, provided that no member contains the whole range of the map. -/
theorem image_preimage_mem_gammaCovers {f : C → Z} (hf : Continuous f) {𝒰 : Set (Set Z)}
    (h𝒰 : 𝒰 ∈ gammaCovers Z) (hne : ∀ U ∈ 𝒰, f ⁻¹' U ≠ univ) :
    (f ⁻¹' ·) '' 𝒰 ∈ gammaCovers C := by
  obtain ⟨hopen, hgam⟩ := h𝒰
  have hcov : IsCover ((f ⁻¹' ·) '' 𝒰) :=
    { nonempty := hopen.nonempty.image _
      covers := fun c => by
        obtain ⟨U, hU, hcU⟩ := hopen.covers (f c)
        exact ⟨_, mem_image_of_mem _ hU, hcU⟩
      not_univ := by
        rintro ⟨U, hU, hUu⟩
        exact hne U hU hUu }
  refine ⟨⟨hcov, ?_⟩, ⟨hcov, ?_, fun c => ?_⟩⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact (hopen.isOpen U hU).preimage hf
  · intro hfin
    apply hgam.infinite
    refine (hfin.biUnion fun T _ => (show {U ∈ 𝒰 | f ⁻¹' U = T}.Finite from ?_)).subset ?_
    · by_cases hT : ∃ U ∈ 𝒰, f ⁻¹' U = T
      · obtain ⟨U₀, hU₀, rfl⟩ := hT
        obtain ⟨c, hc⟩ : ∃ c, c ∉ f ⁻¹' U₀ := by
          by_contra! h
          exact hne U₀ hU₀ (eq_univ_of_forall h)
        refine (hgam.finite_missing (f c)).subset ?_
        rintro U ⟨hU, hUT⟩
        exact ⟨hU, fun hcU => hc (hUT ▸ hcU)⟩
      · refine finite_empty.subset ?_
        rintro U ⟨hU, hUT⟩
        exact hT ⟨U, hU, hUT⟩
    · intro U hU
      exact mem_biUnion (mem_image_of_mem _ hU) ⟨hU, rfl⟩
  · refine ((hgam.finite_missing (f c)).image (f ⁻¹' ·)).subset ?_
    rintro _ ⟨⟨U, hU, rfl⟩, hcU⟩
    exact ⟨U, ⟨hU, hcU⟩, rfl⟩

end TopologyByExample.SelectionPrinciples
