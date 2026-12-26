/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Separation.Hausdorff

/-!
# Covering dimension after adding a cofinite point

One member of any open cover contains the new point. Separate the finitely
many points left over by disjoint open neighbourhoods in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CofinitePoint

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Adding a cofinite point to any Hausdorff space gives covering dimension at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace (CofinitePoint X) := by
  classical
  constructor
  intro m U ho hc
  obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hc point
  let S := base ⁻¹' (U j)ᶜ
  have hf : S.Finite := ((ho j).2 hj).preimage base_injective.injOn
  obtain ⟨W, hw, hd⟩ := hf.t2_separation
  have hex (x : X) : ∃ i, base x ∈ U i := iUnion_eq_univ_iff.mp hc _
  choose f hmem using hex
  let G (i : Fin m) := ⋃ x ∈ S, ⋃ (_ : f x = i), base '' W x
  let V (i : Fin m) := if i = j then U i else U i ∩ G i
  refine ⟨V, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun y ↦ ?_, fun y ↦ ?_⟩
  · unfold V
    split
    · exact ho i
    exact (ho i).inter (isOpen_biUnion fun x _ ↦ isOpen_iUnion fun _ ↦
      openEmbedding.isOpenMap _ (hw x).2)
  · unfold V
    split
    · exact Subset.rfl
    exact inter_subset_left
  · apply mem_iUnion.mpr
    by_cases hy : y ∈ U j
    · exact ⟨j, by rwa [show V j = U j from ite_eq_left rfl]⟩
    cases y with
    | point => exact (hy hj).elim
    | base x =>
      refine ⟨f x, ?_⟩
      unfold V
      split
      · exact hmem x
      exact ⟨hmem x, mem_iUnion₂.mpr ⟨x, hy,
        mem_iUnion.mpr ⟨rfl, mem_image_of_mem base (hw x).1⟩⟩⟩
  · have hsub : {i | y ∈ V i} ⊆ insert j {i | y ∈ G i} := by
      intro i hi
      apply mem_insert_iff.mpr
      by_cases h : i = j
      · exact Or.inl h
      change y ∈ V i at hi
      rw [show V i = U i ∩ G i from ite_eq_right h] at hi
      exact Or.inr hi.2
    have hsingle : {i | y ∈ G i}.Subsingleton := by
      intro i hi k hk
      obtain ⟨a, ha, h⟩ := mem_iUnion₂.mp (show y ∈ G i from hi)
      obtain ⟨b, hb, h'⟩ := mem_iUnion₂.mp (show y ∈ G k from hk)
      obtain ⟨hai, x, hx, hx'⟩ := mem_iUnion.mp h
      obtain ⟨hbk, z, hz, hz'⟩ := mem_iUnion.mp h'
      have he := base_injective (hx'.trans hz'.symm)
      have hab : a = b := by
        by_contra hn
        exact disjoint_left.mp (hd ha hb hn) hx (he.symm ▸ hz)
      exact hai.symm.trans ((congrArg f hab).trans hbk)
    exact (ncard_le_ncard hsub).trans ((ncard_insert_le _ _).trans
      (Nat.add_le_add_right (ncard_le_one_iff_subsingleton.mpr hsingle) 1))

end TopologyByExample.CofinitePoint
