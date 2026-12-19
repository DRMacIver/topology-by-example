/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossFan
public import TopologyByExample.Theorems.Refinements

/-!
# Star-finite refinements from a compact set and isolated points

The finite subcover argument for paracompactness gives star-finiteness directly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- Cover the compact part with finitely many members and add isolated singletons outside. -/
theorem stronglyParacompact_of_compact_and_isolated {X : Type*} [TopologicalSpace X]
    {K : Set X} (hk : IsCompact K) (h : ∀ x ∉ K, IsOpen ({x} : Set X)) :
    StronglyParacompactSpace X := by
  constructor
  intro U ho hu
  obtain ⟨F, hfu, hf, hcov⟩ := hk.elim_finite_subcover_image (c := id) ho
    (by simp only [id, ← sUnion_eq_biUnion, hu, subset_univ])
  have hs : K ⊆ ⋃₀ F := by simpa only [id, ← sUnion_eq_biUnion] using hcov
  let V := F ∪ (fun x ↦ {x}) '' (⋃₀ F)ᶜ
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro v (hv | ⟨x, hx, rfl⟩)
    · exact ho v (hfu hv)
    · exact h x fun hxk ↦ hx (hs hxk)
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ ⋃₀ F
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hx
      exact mem_sUnion.mpr ⟨v, Or.inl hv, hxv⟩
    · exact mem_sUnion.mpr ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  · rintro v (hv | ⟨x, _, rfl⟩)
    · exact ⟨v, hfu hv, Subset.rfl⟩
    obtain ⟨u, h, hx⟩ := mem_sUnion.mp (hu.symm ▸ mem_univ x : x ∈ ⋃₀ U)
    exact ⟨u, h, singleton_subset_iff.mpr hx⟩
  · intro t ht
    refine (hf.insert t).subset ?_
    rintro v ⟨hv | ⟨x, hx, rfl⟩, hm⟩
    · exact Or.inr hv
    have hxt := singleton_inter_nonempty.mp hm
    rcases ht with ht | ⟨y, _, rfl⟩
    · exact (hx (mem_sUnion.mpr ⟨t, ht, hxt⟩)).elim
    · exact Or.inl (congrArg (fun a ↦ ({a} : Set X)) (mem_singleton_iff.mp hxt))

/-- The two exceptional points of the cross fan form a finite set. -/
theorem CrossFan.stronglyParacompact : StronglyParacompactSpace CrossFan := by
  apply stronglyParacompact_of_compact_and_isolated
    (show IsCompact ({CrossFan.p, CrossFan.q} : Set CrossFan) by simp)
  intro x h
  cases x <;> simp_all [CrossFan.isOpen_iff]

end TopologyByExample
