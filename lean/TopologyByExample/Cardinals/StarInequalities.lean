/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarDegrees
import Mathlib.Tactic.TypeStar

/-!
# Upper bounds on the two star degrees

A maximal set with no two members in one element of an open cover
has full star. This one argument supplies three useful bounds on
weak extent, including the bound by extent in T₁ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

open StarCover

universe u

variable (X : Type u) [TopologicalSpace X]

/-- A dense subset has full star for every open cover. -/
theorem weakExtent_le_density : weakExtent X ≤ density X := by
  obtain ⟨D, hd, hm⟩ := exists_dense_mk_le_density X
  exact (weakExtent_le_iff (aleph0_le_density X)).mpr fun _ ho hu ↦
    ⟨D, hm, star_dense ho hu hd⟩

/-- A maximal set separated by the cover is discrete and has full star. -/
theorem weakExtent_le_spread : weakExtent X ≤ spread X := by
  refine (weakExtent_le_iff (aleph0_le_spread X)).mpr fun U ho hu ↦ ?_
  obtain ⟨D, hs, hd⟩ := exists_separated_star hu
  exact ⟨D, mk_le_spread (separated_isDiscrete ho hu hs), hd⟩

/-- Under T₁ the separated set is also closed. -/
theorem weakExtent_le_extent [T1Space X] : weakExtent X ≤ extent X := by
  refine (weakExtent_le_iff (aleph0_le_extent X)).mpr fun U ho hu ↦ ?_
  obtain ⟨D, hs, hd⟩ := exists_separated_star hu
  exact ⟨D, mk_le_extent (separated_isClosed ho hu hs) (separated_isDiscrete ho hu hs), hd⟩

/-- Each element of a subcover can meet at most one selected point. -/
theorem weakExtent_le_lindelofDegree : weakExtent X ≤ lindelofDegree X := by
  have h := aleph0_le_lindelofDegree X
  refine (weakExtent_le_iff h).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hm, he⟩ := (lindelofDegree_le_iff h).mp le_rfl U ho hu
  obtain ⟨D, hs, hd⟩ := exists_separated_star hu
  choose f hf hx using covered he
  let g : D → V := fun x ↦ ⟨f x.val, hf _⟩
  refine ⟨D, (mk_le_of_injective (f := g) ?_).trans hm, hd⟩
  intro x y hxy
  have h' : f x.val = f y.val := congrArg Subtype.val hxy
  exact Subtype.ext (hs _ (hv (hf x.val)) ⟨x.property, hx _⟩ ⟨y.property, h' ▸ hx _⟩)

/-- Choosing a cover element through each selected point suffices. -/
theorem starLindelofDegree_le_weakExtent : starLindelofDegree X ≤ weakExtent X := by
  have h := aleph0_le_weakExtent X
  refine (starLindelofDegree_le_iff h).mpr fun U ho hu ↦ ?_
  obtain ⟨A, hm, he⟩ := (weakExtent_le_iff h).mp le_rfl U ho hu
  choose f hf hx using covered hu
  have hA : A ⊆ ⋃₀ (f '' A) :=
    fun x ha ↦ mem_sUnion.mpr ⟨f x, mem_image_of_mem _ ha, hx _⟩
  exact ⟨f '' A, mk_image_le.trans hm, image_subset_iff.mpr fun x _ ↦ hf x,
    univ_subset_iff.mp (he ▸ star_mono (𝒰 := U) hA)⟩

/-- A subfamily with dense union has full star. -/
theorem starLindelofDegree_le_weakLindelofDegree :
    starLindelofDegree X ≤ weakLindelofDegree X := by
  have h := aleph0_le_weakLindelofDegree X
  refine (starLindelofDegree_le_iff h).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hv, hm, hd⟩ := (weakLindelofDegree_le_iff h).mp le_rfl U ho hu
  exact ⟨V, hm, hv, star_dense ho hu hd⟩

end TopologyByExample.Cardinals
