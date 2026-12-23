/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OmegaGroupableImages

/-!
# Groupable ω-subcovers in closed subspaces

A closed subspace of a space with groupable ω-subcovers has groupable ω-subcovers: enlarge each
member of an ω-cover of the subspace by the complement of the subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Groupable ω-subcovers pass to closed subspaces. -/
theorem OmegaChooseGroupable.of_isClosedEmbedding (h : OmegaChooseGroupable Y) {f : X → Y}
    (hf : IsClosedEmbedding f) : OmegaChooseGroupable X := by
  classical
  intro U hU
  let ψ (u : Set X) : Set Y := (f '' uᶜ)ᶜ
  have hψ (u : Set X) : f ⁻¹' ψ u = u := by
    simp only [ψ, preimage_compl, preimage_image_eq _ hf.injective, compl_compl]
  have hsub (u : Set X) (y : Y) (hy : ∀ x, f x = y → x ∈ u) : y ∈ ψ u := by
    rintro ⟨x, hx, rfl⟩
    exact hx (hy x rfl)
  have hT : ψ '' U ∈ omegaCovers Y := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ ?_
    · rintro _ ⟨u, hu, rfl⟩
      exact (hf.isClosedMap _ (hU.1.isOpen u hu).isClosed_compl).isOpen_compl
    · rintro ⟨u, hu, h⟩
      exact hU.1.not_univ (by rwa [← hψ u, h, preimage_univ] at hu)
    · obtain ⟨u, hu, hs⟩ := hU.2.finite_subset (s.preimage f hf.injective.injOn)
      exact ⟨_, mem_image_of_mem _ hu, fun y hy ↦ hsub u y fun x hx ↦
        hs (Finset.mem_coe.mpr (Finset.mem_preimage.mpr (hx ▸ hy)))⟩
  obtain ⟨V, hV, hg⟩ := h _ hT
  refine ⟨(f ⁻¹' ·) '' V, ?_, hg.image (f ⁻¹' ·) ?_ ?_ f fun _ _ ↦ Subset.rfl⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨u, hu, rfl⟩ := hV hv
    simpa only [hψ] using hu
  · intro v hv w hw hvw
    obtain ⟨u, -, rfl⟩ := hV hv
    obtain ⟨u', -, rfl⟩ := hV hw
    simp only [hψ] at hvw
    rw [hvw]
  · intro v hv
    obtain ⟨u, hu, rfl⟩ := hV hv
    simp only [hψ]
    exact ⟨hU.1.isOpen u hu, fun h ↦ hU.1.not_univ (h ▸ hu)⟩

/-- Groupable ω-subcovers pass from a disjoint sum to its summands. -/
theorem OmegaChooseGroupable.of_sum (h : OmegaChooseGroupable (X ⊕ Y)) :
    OmegaChooseGroupable X ∧ OmegaChooseGroupable Y :=
  ⟨h.of_isClosedEmbedding .inl, h.of_isClosedEmbedding .inr⟩

end TopologyByExample.SelectionPrinciples
