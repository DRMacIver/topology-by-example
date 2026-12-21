/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableTipDiagonal
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Tactic.TypeStar

/-!
# Metacompactness with a compact remainder

An open metacompact subspace with compact complement suffices for metacompactness.
This applies to the extension of the antipodal quotient by a cocountable point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- Extend a point-finite refinement on the open subspace by finitely many cover
members covering its complement. -/
theorem metacompactSpace_of_openEmbedding_compact_compl {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [MetacompactSpace X]
    {f : X → Y} (hf : IsOpenEmbedding f) (hc : IsCompact (range f)ᶜ) :
    MetacompactSpace Y := by
  constructor
  intro U ho hu
  obtain ⟨W, hWU, hWf, hW⟩ := hc.elim_finite_subcover_image (c := id) ho
    (by simp only [id, ← sUnion_eq_biUnion, hu, subset_univ])
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    ((fun u ↦ f ⁻¹' u) '' U) (by
      rintro _ ⟨u, h, rfl⟩
      exact (ho _ h).preimage hf.continuous) (by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨u, h, hx⟩ := mem_sUnion.mp (hu ▸ mem_univ (f x) : f x ∈ ⋃₀ U)
      exact mem_sUnion.mpr ⟨f ⁻¹' u, mem_image_of_mem _ h, hx⟩)
  let F (v : V) := f '' (v : Set X)
  have hF (y : Y) : {v : V | y ∈ F v}.Finite := by
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      exact (hVf x).subset fun v hv ↦ (hf.injective.mem_set_image).mp hv
    · apply finite_empty.subset
      rintro v ⟨x, _, hx⟩
      exact (hy ⟨x, hx⟩).elim
  refine ⟨W ∪ range F, ?_, ?_, ?_, ?_⟩
  · rintro w (h | ⟨v, rfl⟩)
    · exact ho _ (hWU h)
    · exact hf.isOpenMap _ (hVo _ v.property)
  · refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ range f
    · obtain ⟨x, rfl⟩ := hy
      obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hV ▸ mem_univ x : x ∈ ⋃₀ V)
      exact mem_sUnion.mpr ⟨F ⟨v, hv⟩, Or.inr (mem_range_self _), mem_image_of_mem f hx⟩
    · obtain ⟨w, hw, hwy⟩ := mem_iUnion₂.mp (hW hy)
      exact mem_sUnion.mpr ⟨w, Or.inl hw, hwy⟩
  · intro y
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hWf.union ((hF y).image F)).subset
    rintro _ ⟨⟨w, h | ⟨v, rfl⟩⟩, hy, rfl⟩
    · exact Or.inl h
    · exact Or.inr ⟨v, hy, rfl⟩
  · rintro w (h | ⟨v, rfl⟩)
    · exact ⟨w, hWU h, Subset.rfl⟩
    · obtain ⟨_, ⟨u, hu', rfl⟩, hv⟩ := hVU _ v.property
      exact ⟨u, hu', image_subset_iff.mpr hv⟩

/-- The cocountable extension adds just one point to the open metacompact subspace. -/
theorem CountableTip.metacompact {X : Type} [TopologicalSpace X] [MetacompactSpace X] :
    MetacompactSpace (CountableTip.Space X) := by
  apply metacompactSpace_of_openEmbedding_compact_compl (CountableTip.old_embedding (X := X))
  rw [CountableTip.compl_range_old]
  exact isCompact_singleton

/-- The original antipodal quotient is regular and second countable, hence paracompact. -/
theorem AntipodalTip.metacompact : MetacompactSpace AntipodalTip.Space := by
  have := AntipodalSequences.regular
  have := AntipodalSequences.second_countable
  exact CountableTip.metacompact

end TopologyByExample
