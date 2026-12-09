/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Solutions.SelectionAdditivity.Covers

/-!
# `S_fin(Γ, Ω)` and `S₁(Γ, Ω)` pass to closed subspaces

If `Z` has the selection property `S_fin(Γ, Ω)` (or `S₁(Γ, Ω)`) and `f : C → Z` is a closed
embedding, then `C` has the same property. Given open `γ`-covers of `C`, extend each member
`V` to the open set `f '' V ∪ (range f)ᶜ` of `Z`; this gives open `γ`-covers of `Z`. Apply the
property in `Z` and take preimages of the selected sets. In particular both properties are
hereditary for closed subsets and invariant under homeomorphisms.

## Main results

* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_isClosedEmbedding`
* `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_isClosedEmbedding`
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_isClosed` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_isClosed`: closed subspaces.
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_congr` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_congr`: homeomorphism invariance.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.SelectionPrinciples

variable {C Z : Type*} [TopologicalSpace C] [TopologicalSpace Z]

/-- `S_fin(Γ, Ω)` passes from a space to any space that closed-embeds in it. -/
theorem selectionSfin_gamma_omega_of_isClosedEmbedding {f : C → Z} (hf : IsClosedEmbedding f)
    (hZ : SelectionSfin (gammaCovers Z) (omegaCovers Z)) :
    SelectionSfin (gammaCovers C) (omegaCovers C) := by
  intro 𝒰 h𝒰
  obtain ⟨𝒢, h𝒢, hω⟩ := hZ (fun n => closedExtend f '' 𝒰 n)
    (fun n => image_closedExtend_mem_gammaCovers hf (h𝒰 n))
  refine ⟨fun n => (f ⁻¹' ·) '' 𝒢 n, fun n => ⟨(h𝒢 n).1.image _, ?_⟩, ?_⟩
  · rintro _ ⟨W, hW, rfl⟩
    obtain ⟨V, hV, rfl⟩ := (h𝒢 n).2 hW
    simpa only [preimage_closedExtend hf.injective] using hV
  · rw [← image_iUnion]
    refine image_preimage_mem_omegaCovers hf.continuous hω fun W hW => ?_
    obtain ⟨n, hn⟩ := mem_iUnion.1 hW
    obtain ⟨V, hV, rfl⟩ := (h𝒢 n).2 hn
    rw [preimage_closedExtend hf.injective]
    rintro rfl
    exact (h𝒰 n).1.not_univ hV

/-- `S₁(Γ, Ω)` passes from a space to any space that closed-embeds in it. -/
theorem selectionS1_gamma_omega_of_isClosedEmbedding {f : C → Z} (hf : IsClosedEmbedding f)
    (hZ : SelectionS1 (gammaCovers Z) (omegaCovers Z)) :
    SelectionS1 (gammaCovers C) (omegaCovers C) := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hω⟩ := hZ (fun n => closedExtend f '' 𝒰 n)
    (fun n => image_closedExtend_mem_gammaCovers hf (h𝒰 n))
  choose V hV hVU using hU
  have hVeq : ∀ n, f ⁻¹' U n = V n := fun n => by
    rw [← hVU n, preimage_closedExtend hf.injective]
  refine ⟨V, hV, ?_⟩
  have : range V = (f ⁻¹' ·) '' range U := by
    rw [← range_comp]
    exact congrArg range (funext fun n => (hVeq n).symm)
  rw [this]
  refine image_preimage_mem_omegaCovers hf.continuous hω ?_
  rintro _ ⟨n, rfl⟩
  rw [hVeq n]
  rintro h
  exact (h𝒰 n).1.not_univ (h ▸ hV n)

/-- `S_fin(Γ, Ω)` is hereditary for closed subsets. -/
theorem selectionSfin_gamma_omega_of_isClosed {A : Set Z} (hA : IsClosed A)
    (hZ : SelectionSfin (gammaCovers Z) (omegaCovers Z)) :
    SelectionSfin (gammaCovers A) (omegaCovers A) :=
  selectionSfin_gamma_omega_of_isClosedEmbedding hA.isClosedEmbedding_subtypeVal hZ

/-- `S₁(Γ, Ω)` is hereditary for closed subsets. -/
theorem selectionS1_gamma_omega_of_isClosed {A : Set Z} (hA : IsClosed A)
    (hZ : SelectionS1 (gammaCovers Z) (omegaCovers Z)) :
    SelectionS1 (gammaCovers A) (omegaCovers A) :=
  selectionS1_gamma_omega_of_isClosedEmbedding hA.isClosedEmbedding_subtypeVal hZ

/-- `S_fin(Γ, Ω)` is invariant under homeomorphisms. -/
theorem selectionSfin_gamma_omega_congr (e : C ≃ₜ Z) :
    SelectionSfin (gammaCovers C) (omegaCovers C) ↔
      SelectionSfin (gammaCovers Z) (omegaCovers Z) :=
  ⟨selectionSfin_gamma_omega_of_isClosedEmbedding e.symm.isClosedEmbedding,
    selectionSfin_gamma_omega_of_isClosedEmbedding e.isClosedEmbedding⟩

/-- `S₁(Γ, Ω)` is invariant under homeomorphisms. -/
theorem selectionS1_gamma_omega_congr (e : C ≃ₜ Z) :
    SelectionS1 (gammaCovers C) (omegaCovers C) ↔
      SelectionS1 (gammaCovers Z) (omegaCovers Z) :=
  ⟨selectionS1_gamma_omega_of_isClosedEmbedding e.symm.isClosedEmbedding,
    selectionS1_gamma_omega_of_isClosedEmbedding e.isClosedEmbedding⟩

end TopologyByExample.SelectionPrinciples
