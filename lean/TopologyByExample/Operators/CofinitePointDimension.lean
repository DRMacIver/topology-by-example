/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Covering dimension after adjoining a cofinite point

In any open cover, keep one member containing the extra point. Only finitely
many points remain, so the Hausdorff axiom supplies disjoint open sets for them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CofinitePoint

/-- The cofinite-point extension of a Hausdorff space has covering dimension at most one. -/
theorem dimAtMostOne {X : Type*} [TopologicalSpace X] [T2Space X] :
    DimAtMostOneSpace (CofinitePoint X) := by
  classical
  constructor
  intro m U ho hc
  have hcov (x : CofinitePoint X) : ∃ i, x ∈ U i :=
    mem_iUnion.mp (hc.symm ▸ mem_univ x)
  choose k hk using hcov
  let j := k point
  let L := base ⁻¹' (U j)ᶜ
  have hl : L.Finite := ((ho j).2 (hk point)).preimage base_injective.injOn
  obtain ⟨V, hv, hd⟩ := hl.t2_separation
  let W (i : Fin m) := U i ∩ (⋃ x ∈ L, ⋃ (_ : k (base x) = i), base '' V x)
  have hw (i : Fin m) : IsOpen (W i) :=
    (ho i).inter (isOpen_biUnion fun x _ ↦ isOpen_iUnion fun _ ↦
      openEmbedding.isOpenMap _ (hv x).2)
  let G (i : Fin m) := if i = j then U i else W i
  refine ⟨G, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · unfold G
    split
    · exact ho i
    exact hw i
  · unfold G
    split
    · exact Subset.rfl
    exact inter_subset_left
  · apply mem_iUnion.mpr
    by_cases hx : x ∈ U j
    · exact ⟨j, by simpa [G] using hx⟩
    cases x with
    | point => exact (hx (hk point)).elim
    | base y =>
      have hne : k (base y) ≠ j := fun he ↦ hx (he ▸ hk (base y))
      refine ⟨k (base y), ?_⟩
      rw [show G (k (base y)) = W (k (base y)) from ite_eq_right hne]
      exact ⟨hk _, mem_iUnion₂.mpr ⟨y, hx, mem_iUnion.mpr ⟨rfl, mem_image_of_mem _ (hv y).1⟩⟩⟩
  · have hsub : {i | x ∈ G i} ⊆ insert j {i | x ∈ W i} := by
      intro i hi
      by_cases h : i = j
      · exact .inl h
      right
      change x ∈ G i at hi
      change x ∈ W i
      rwa [show G i = W i from ite_eq_right h] at hi
    have hcard : {i | x ∈ W i}.ncard ≤ 1 := by
      apply ncard_le_one_iff_subsingleton.mpr
      rintro i ⟨_, hi⟩ i' ⟨_, hi'⟩
      obtain ⟨y, hy, h⟩ := mem_iUnion₂.mp hi
      obtain ⟨y', hy', h'⟩ := mem_iUnion₂.mp hi'
      obtain ⟨rfl, z, hz, rfl⟩ := mem_iUnion.mp h
      obtain ⟨rfl, z', hz', he⟩ := mem_iUnion.mp h'
      obtain rfl := base_injective he
      have hyy : y = y' := by_contra fun hne ↦ disjoint_left.mp (hd hy hy' hne) hz hz'
      rw [hyy]
    exact (ncard_le_ncard hsub).trans ((ncard_insert_le _ _).trans (Nat.add_le_add_right hcard 1))

end TopologyByExample.CofinitePoint
