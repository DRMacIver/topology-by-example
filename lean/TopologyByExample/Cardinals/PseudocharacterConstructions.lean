/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiagonalPowers
public import TopologyByExample.Cardinals.OpenIntersectionUnions
import Mathlib.Tactic.TypeStar

/-!
# Pseudocharacter of sums, products and powers

Use open intersections in the factors to isolate points in a sum or
a product. Conversely, in a power of a nontrivial space every coordinate
must occur in some finite support in a family isolating one point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

/-- Singletons in a topological sum are open intersections in their own summands. -/
theorem pseudocharacter_sum (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] :
    pseudocharacter (X ⊕ Y) = max (pseudocharacter X) (pseudocharacter Y) := by
  refine le_antisymm ?_ (max_le
    (pseudocharacter_le_of_isEmbedding IsOpenEmbedding.inl.isEmbedding)
    (pseudocharacter_le_of_isEmbedding IsOpenEmbedding.inr.isEmbedding))
  have hκ := (aleph0_le_pseudocharacter X).trans (le_max_left _ (pseudocharacter Y))
  refine (pseudocharacter_le_iff_intersection hκ).mpr ?_
  rintro (x | y)
  · rw [← image_singleton]
    exact ((pseudocharacter_le_iff_intersection hκ).mp (le_max_left ..) x).image_id
      IsOpenEmbedding.inl hκ
  rw [← image_singleton]
  exact ((pseudocharacter_le_iff_intersection hκ).mp (le_max_right ..) y).image_id
    IsOpenEmbedding.inr hκ

/-- Isolate each coordinate separately. -/
theorem pseudocharacter_prod_le (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] :
    pseudocharacter (X × Y) ≤ max (pseudocharacter X) (pseudocharacter Y) := by
  have hκ := (aleph0_le_pseudocharacter X).trans (le_max_left _ (pseudocharacter Y))
  refine (pseudocharacter_le_iff_intersection hκ).mpr fun p ↦ ?_
  have he : ({p} : Set (X × Y)) = (Prod.fst ⁻¹' {p.1}) ∩ (Prod.snd ⁻¹' {p.2}) :=
    Set.ext fun _ ↦ Prod.ext_iff
  rw [he]
  exact (((pseudocharacter_le_iff_intersection hκ).mp (le_max_left ..) p.1).preimage_id
    continuous_fst).inter
    (((pseudocharacter_le_iff_intersection hκ).mp (le_max_right ..) p.2).preimage_id
      continuous_snd) hκ

/-- Nonempty factors embed in the product, giving equality. -/
theorem pseudocharacter_prod (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] [Nonempty X] [Nonempty Y] :
    pseudocharacter (X × Y) = max (pseudocharacter X) (pseudocharacter Y) :=
  le_antisymm (pseudocharacter_prod_le X Y) (max_le
    (pseudocharacter_le_of_isEmbedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)))
    (pseudocharacter_le_of_isEmbedding (isEmbedding_prodMkRight (Classical.arbitrary X))))


/-- A small isolating family of basic neighbourhoods has small total support.
Changing a coordinate outside that support would leave a second point. -/
theorem mk_le_pseudocharacter_power (I X : Type u) [TopologicalSpace X] [T1Space X]
    [Nontrivial X] : #I ≤ pseudocharacter (I → X) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  have hκ := aleph0_le_pseudocharacter (I → X)
  obtain ⟨U, ho, he, hm⟩ := (pseudocharacter_le_iff_intersection hκ).mp le_rfl (fun _ ↦ a)
  choose F V hv hf using fun u : U ↦
    isOpen_pi_iff.mp (ho _ u.property).1 _ ((ho _ u.property).2 rfl)
  have hs : (univ : Set I) ⊆ ⋃ u, (F u : Set I) := by
    intro i _
    by_contra hn
    let z (j : I) := if i = j then b else a
    have hz : z ∈ ⋂ u ∈ U, id u := by
      refine mem_iInter₂.mpr fun u hu ↦ hf ⟨u, hu⟩ ?_
      intro j hj
      have hij : i ≠ j := fun h ↦ hn (mem_iUnion.mpr ⟨⟨u, hu⟩, h ▸ hj⟩)
      simpa only [z, ite_eq_right hij] using (hv ⟨u, hu⟩ j hj).2
    exact hab (by simpa [z] using (congrFun (show z = fun _ ↦ a from he.subset hz) i).symm)
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hs).trans (mk_iUnion_le_of_bounds hκ hm fun u ↦
    (le_aleph0_iff_set_countable.mpr (F u).finite_toSet.countable).trans hκ)

end TopologyByExample.Cardinals
