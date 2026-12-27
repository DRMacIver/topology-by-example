/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlsterCovers

/-!
# Alster covers capturing each compact set in one member

Closing a family under finite unions interpolates between the
two formulations of an Alster cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alster

variable {X : Type*} [TopologicalSpace X]

/-- One may ask for each compactum to lie in a single member of the input family. -/
theorem iff_compact_cover : Alster X ↔
    ∀ G : Set (Set X), (∀ U ∈ G, IsGδ U) →
      (∀ K : Set X, IsCompact K → ∃ U ∈ G, K ⊆ U) →
      ∃ H ⊆ G, H.Countable ∧ ⋃₀ H = univ := by
  classical
  refine ⟨fun h G hg hc ↦ h G hg fun K hk ↦ ?_, fun h G hg hc ↦ ?_⟩
  · obtain ⟨U, hu, hs⟩ := hc K hk
    exact ⟨{U}, by simpa using hu, by simpa using hs⟩
  let S := {U : Set X | ∃ D ⊆ G, D.Finite ∧ U = ⋃₀ D}
  have hs : ∀ U ∈ S, IsGδ U := by
    rintro _ ⟨D, hd, hf, rfl⟩
    exact .sUnion hf fun V hv ↦ hg V (hd hv)
  have he (K : Set X) (hk : IsCompact K) : ∃ U ∈ S, K ⊆ U := by
    obtain ⟨D, hd, hD⟩ := hc K hk
    refine ⟨_, ⟨(D : Set (Set X)), fun U hu ↦ hd U hu, D.finite_toSet, rfl⟩, ?_⟩
    simpa only [sUnion_eq_biUnion, Finset.mem_coe] using hD
  obtain ⟨H, hh, hh', hH⟩ := h S hs he
  choose! D hd hf hv using fun U (hu : U ∈ H) ↦ hh hu
  refine ⟨⋃ U ∈ H, D U, iUnion₂_subset hd, hh'.biUnion fun U hu ↦ (hf U hu).countable,
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hH.ge (mem_univ x))
  exact sUnion_mono (subset_iUnion₂_of_subset U hu Subset.rfl) ((hv U hu).le hx)

end TopologyByExample.Alster
