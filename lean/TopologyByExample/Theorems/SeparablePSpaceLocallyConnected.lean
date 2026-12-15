/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PSpaces

/-!
# Separable P-spaces are locally connected

Let `X` be a separable P-space, `D` a countable dense subset, `x ∈ X` and `U` an open
neighbourhood of `x`. Intersecting `U` with the complements of the closures of those points
`d ∈ D` with `x ∉ closure {d}` gives a countable intersection of open sets, hence an open set
`V ∋ x`. Every point `d ∈ D ∩ V` satisfies `x ∈ closure {d}`, so `{x, d}` is preconnected; the
union of these pairs is preconnected and dense in `V`, hence `V` is connected. Thus `X` is locally
connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SeparablePSpaceLocallyConnected

variable {X : Type*} [TopologicalSpace X]

/-- A two-point set `{x, d}` with `x ∈ closure {d}` is preconnected. -/
theorem isPreconnected_pair {x d : X} (h : x ∈ closure ({d} : Set X)) :
    IsPreconnected ({x, d} : Set X) :=
  isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert_of_mem _ rfl)) (by
    rintro y (rfl | rfl)
    · exact h
    · exact subset_closure rfl)

/-- A separable P-space is locally connected. -/
theorem locallyConnectedSpace_of_pSpace_of_separable [PSpace X] [SeparableSpace X] :
    LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x U hU
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  set E : Set X := {d | d ∈ D ∧ x ∉ closure ({d} : Set X)} with hE
  have hEc : E.Countable := hDc.mono fun d hd ↦ hd.1
  set V : Set X := W ∩ ⋂ d ∈ E, (closure ({d} : Set X))ᶜ with hV
  have hVg : IsGδ V :=
    hWo.isGδ.inter (IsGδ.biInter hEc fun d _ ↦ isClosed_closure.isOpen_compl.isGδ)
  have hVo : IsOpen V := isOpen_of_isGδ hVg
  have hxV : x ∈ V := ⟨hxW, mem_iInter₂.2 fun d hd ↦ hd.2⟩
  have hclos : ∀ d ∈ D ∩ V, x ∈ closure ({d} : Set X) := by
    rintro d ⟨hdD, -, hdI⟩
    by_contra hx
    exact (mem_iInter₂.1 hdI d ⟨hdD, hx⟩) (subset_closure rfl)
  set S : Set X := ⋃ d ∈ D ∩ V, ({x, d} : Set X) with hS
  have hSV : insert x S ⊆ V := by
    refine insert_subset hxV (iUnion₂_subset fun d hd ↦ ?_)
    rintro y (rfl | rfl)
    · exact hxV
    · exact hd.2
  have hSconn : IsPreconnected (insert x S) := by
    have : insert x S = ⋃ d ∈ insert x (D ∩ V), ({x, d} : Set X) := by
      ext y
      simp only [hS, mem_insert_iff, mem_iUnion, mem_inter_iff, exists_prop]
      constructor
      · rintro (h | ⟨d, hd, hy⟩)
        · exact ⟨x, Or.inl rfl, Or.inl h⟩
        · exact ⟨d, Or.inr hd, hy⟩
      · rintro ⟨d, h | hd, hy⟩
        · left; rcases hy with hy | hy <;> simp_all
        · exact Or.inr ⟨d, hd, hy⟩
    rw [this]
    refine IsPreconnected.biUnion_of_reflTransGen (fun d hd ↦ ?_) (fun i hi j _ ↦ ?_)
    · rcases hd with rfl | hd
      · rw [pair_eq_singleton]; exact isPreconnected_singleton
      · exact isPreconnected_pair (hclos d hd)
    · exact Relation.ReflTransGen.single ⟨⟨x, by simp, by simp⟩, hi⟩
  have hVcl : V ⊆ closure (insert x S) := by
    refine (hDd.open_subset_closure_inter hVo).trans (closure_mono ?_)
    rintro d ⟨hdV, hdD⟩
    exact subset_insert _ _ (mem_iUnion₂.2 ⟨d, ⟨hdD, hdV⟩, by simp⟩)
  exact ⟨V, fun y hy ↦ hWU hy.1, hVo, hxV, ⟨x, hxV⟩, hSconn.subset_closure hSV hVcl⟩

end TopologyByExample.SeparablePSpaceLocallyConnected
