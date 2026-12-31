/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorUltrafilter.Motions

/-!
# Which ultrafilter extensions are homogeneous?

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

open UltrafilterClosedExtension

variable {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ}

/-- The points of the closed part that can be carried to the open
part by homeomorphisms are isolated in the closed part. -/
theorem isolated_of_moves (e : UltrafilterClosedExtension R u ≃ₜ UltrafilterClosedExtension R u)
    {r : R} {n : ℕ} (he : e (inl r) = inr n) : IsOpen ({r} : Set R) := by
  let f := e ∘ inl
  have hf : IsClosedEmbedding f := e.isClosedEmbedding.comp isClosedEmbedding_inl
  let U := (range f)ᶜ
  have ho : IsOpen U := hf.isClosed_range.isOpen_compl
  have hn : U.Nonempty := by
    refine ⟨e (inr 0), ?_⟩
    rintro ⟨a, ha⟩
    have h := e.injective ha
    cases h
  have hi : IsOpen (insert (inr n) U) := by
    apply isOpen_iff.mpr
    refine .inr ⟨?_, mem_of_superset (preimage_inr_mem_of_isOpen ho hn)
      (preimage_mono (subset_insert _ _))⟩
    have hs : inl ⁻¹' insert (inr n) U = inl ⁻¹' U := by
      ext a
      simp
    rw [hs]
    exact isOpen_preimage_inl ho
  have hs : f ⁻¹' insert (inr n) U = {r} := by
    ext a
    refine ⟨fun h ↦ hf.injective ((h.resolve_right ?_).trans he.symm), ?_⟩
    · exact not_not.mpr (mem_range_self a)
    rintro rfl
    exact .inl he
  exact hs ▸ hi.preimage hf.continuous

theorem discrete_of_homogeneous
    [h : HomogeneousSpace (UltrafilterClosedExtension R u)] : DiscreteTopology R := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro r
  obtain ⟨e, he⟩ := h.out (inl r) (inr 0)
  exact isolated_of_moves e he

theorem discrete_of_supported
    [h : StronglyLocallyHomogeneousSpace (UltrafilterClosedExtension R u)] :
    DiscreteTopology R := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro r
  obtain ⟨U, ho, hr, -, hm⟩ := h.out (inl r) univ isOpen_univ (mem_univ _)
  obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem
    (preimage_inr_mem_of_isOpen ho ⟨_, hr⟩)
  obtain ⟨e, he, -⟩ := hm _ hr (inr n) hn
  exact isolated_of_moves e he

theorem homogeneity (hu : (u : Filter ℕ) ≤ cofinite) :
    (HomogeneousSpace (UltrafilterClosedExtension R u) ↔ DiscreteTopology R) ∧
      (StronglyLocallyHomogeneousSpace (UltrafilterClosedExtension R u) ↔
        DiscreteTopology R) :=
  ⟨⟨fun _ ↦ discrete_of_homogeneous (u := u), fun _ ↦ homogeneous hu⟩,
    ⟨fun _ ↦ discrete_of_supported (u := u), fun _ ↦ supported hu⟩⟩

end TopologyByExample.CantorUltrafilter
