/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThreeTips
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.DisjointOnCountable

/-!
# Covering dimension of the extension by three points

Retain one cover member for each added point. The member containing the
cocountable point misses only countably many original points. A disjoint
open shrinking there, as for the extension by one point with cocountable
neighbourhoods, gives at most one further member through any point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.ThreeTips

variable {X : Type} [TopologicalSpace X] [NormalSpace X] (f : X → ℝ)

/-- The three added points require at most three retained members of a finite cover. -/
theorem dimension_le_three : CoveringDimLe (Space f) 3 := by
  classical
  intro m U ho hc
  choose k hk using fun t ↦ mem_iUnion.mp (show tip f t ∈ ⋃ i, U i by rw [hc]; trivial)
  let T (i : Fin m) := old f ⁻¹' U i
  have hto (i) : IsOpen (T i) := (ho i).1
  have htc : (⋃ i, T i) = univ := by
    unfold T
    rw [← preimage_iUnion, hc, preimage_univ]
  have hf : (T (k none))ᶜ.Countable := (ho (k none)).2.1 (hk none)
  obtain ⟨W, hwo, hsub, hwc, hdis⟩ := CountableTip.disjoint_on_countable T hto htc _ hf
  let V (i : Fin m) := if i ∈ range k then U i else old f '' W i
  have hW (i) : old f '' W i ⊆ U i := image_subset_iff.mpr (hsub i)
  have keep (t) : V (k t) = U (k t) := ite_eq_left (mem_range_self _)
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall ?_, fun p ↦ ?_⟩
  · unfold V
    split
    · exact ho i
    · exact (old_embedding f).isOpenMap _ (hwo i)
  · unfold V
    split
    · exact subset_rfl
    · exact hW i
  · rintro (x | t)
    · by_cases hx : old f x ∈ U (k none)
      · exact mem_iUnion.mpr ⟨k none, (keep none).symm ▸ hx⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hwc (show x ∈ (T (k none))ᶜ from hx))
      refine mem_iUnion.mpr ⟨i, ?_⟩
      unfold V
      split
      · exact hsub i hi
      · exact mem_image_of_mem _ hi
    · exact mem_iUnion.mpr ⟨k t, (keep t).symm ▸ hk t⟩
  let A := {i | p ∈ old f '' W i}
  have ha : A.Subsingleton := by
    rintro i ⟨x, hx, rfl⟩ j ⟨y, hy, he⟩
    obtain rfl := old_injective f he
    by_contra hij
    exact disjoint_left.mp (hdis hij) hx hy
  have hle : {i | p ∈ V i} ⊆ range k ∪ A := by
    intro i hi
    by_cases h : i ∈ range k
    · exact Or.inl h
    change p ∈ V i at hi
    rw [show V i = old f '' W i from ite_eq_right h] at hi
    exact Or.inr hi
  have hk3 : (range k).ncard ≤ 3 := by
    rw [← image_univ]
    refine (ncard_image_le (toFinite _)).trans ?_
    rw [ncard_univ, Nat.card_eq_fintype_card]
    decide
  exact (ncard_le_ncard hle).trans ((ncard_union_le _ _).trans
    (Nat.add_le_add hk3 (ncard_le_one_iff_subsingleton.mpr ha)))

/-- The extension of a normal space by the three points is finite-dimensional. -/
theorem dimension : FiniteDimensionalSpace (Space f) := ⟨3, dimension_le_three f⟩

end TopologyByExample.ThreeTips
