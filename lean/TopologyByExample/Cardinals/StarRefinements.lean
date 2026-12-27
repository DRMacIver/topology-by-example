/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StarInequalities
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.Collectionwise
import Mathlib.Tactic.TypeStar

/-!
# When a star selection controls a subcover

Two point-star refinements turn a family with full star into a
subcover of the original cover of no greater cardinality. Disjoint
open expansions of a closed discrete set give a lower bound on
the number of points needed for a star.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal hiding univ
open Set Topology TopologicalSpace Function

namespace TopologyByExample.Cardinals

open StarCover

universe u

variable (X : Type u) [TopologicalSpace X]

/-- In fully T₄ spaces both star degrees coincide with the Lindelöf degree. -/
theorem lindelofDegree_le_starLindelofDegree [FullyT4Space X] :
    lindelofDegree X ≤ starLindelofDegree X := by
  have hk := aleph0_le_starLindelofDegree X
  refine (lindelofDegree_le_iff hk).mpr fun U ho hu ↦ ?_
  obtain ⟨V, hvo, hv, h₁⟩ := FullyT4Space.pointStar_refinement U ho hu
  obtain ⟨W, hwo, hw, h₂⟩ := FullyT4Space.pointStar_refinement V hvo hv
  obtain ⟨S, hm, hs, he⟩ := (starLindelofDegree_le_iff hk).mp le_rfl W hwo hw
  let T := {w ∈ S | w.Nonempty}
  choose f hf using fun t : T ↦ t.property.2
  choose g hg hsub using h₁
  refine ⟨range (fun t ↦ g (f t)), forall_mem_range.mpr fun t ↦ hg (f t),
    mk_range_le.trans ((mk_le_mk_of_subset (sep_subset S Set.Nonempty)).trans hm),
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨w, hW, hx, t, ht, z, hz, hzt⟩ :=
    mem_family_star.mp (he.symm ▸ mem_univ x : x ∈ star (⋃₀ S) W)
  obtain ⟨v, hv, hsub'⟩ := h₂ z
  let a : T := ⟨t, ht, z, hzt⟩
  have ha : f a ∈ v := hsub' t (hs ht) hzt (hf a)
  exact mem_sUnion.mpr ⟨_, mem_range_self a, hsub (f a) v hv ha (hsub' w hW hz hx)⟩

/-- A point selection must hit each member of a disjoint open expansion. -/
theorem extent_le_weakExtent [CollectionwiseHausdorffSpace X] :
    extent X ≤ weakExtent X := by
  have hk := aleph0_le_weakExtent X
  refine (extent_le_iff hk).mpr fun D hc hd ↦ ?_
  obtain ⟨U, ho, hm, hp⟩ := CollectionwiseHausdorffSpace.expand D hc hd
  let V := insert Dᶜ (range U)
  have hv : ∀ v ∈ V, IsOpen v := by
    rintro _ (rfl | ⟨i, rfl⟩)
    · exact hc.isOpen_compl
    exact ho i
  have hcov : ⋃₀ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ D
    · exact mem_sUnion.mpr ⟨_, .inr (mem_range_self ⟨x, hx⟩), hm ⟨x, hx⟩⟩
    exact mem_sUnion.mpr ⟨_, .inl rfl, hx⟩
  obtain ⟨A, ha, hs⟩ := (weakExtent_le_iff hk).mp le_rfl V hv hcov
  have hits (i : D) : ∃ a : A, a.val ∈ U i := by
    obtain ⟨v, hv, hi, x, hx, h⟩ := mem_star.mp (hs.symm ▸ mem_univ i.val : i.val ∈ star A V)
    rcases hv with rfl | ⟨j, rfl⟩
    · exact (hi i.property).elim
    have hij : i = j := by_contra fun hn ↦ disjoint_left.mp (hp hn) (hm i) hi
    exact ⟨⟨x, hx⟩, hij.symm ▸ h⟩
  choose f hf using hits
  refine (mk_le_of_injective (f := f) ?_).trans ha
  intro i j h
  by_contra hn
  exact disjoint_left.mp (hp hn) (hf i) (h.symm ▸ hf j)

end TopologyByExample.Cardinals
