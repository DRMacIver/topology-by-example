/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.SubmaximalFiltered

/-!
# Countable type of submaximal spaces

Each compact subset contains only finitely many points nonisolated in
the ambient space. Adjoining compact witnesses for those finitely many
points suffices to obtain a compact witness for the entire set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem finite_witness (h : PointwiseCountableType X) {A : Set X} (ha : A.Finite) :
    ∃ L : Set X, A ⊆ L ∧ IsCompact L ∧ (𝓝ˢ L).IsCountablyGenerated := by
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    exact ⟨∅, Subset.rfl, isCompact_empty, by rw [isOpen_empty.nhdsSet_eq]; infer_instance⟩
  | @insert x A _ _ ih =>
    obtain ⟨L, hs, hl, hc⟩ := ih
    obtain ⟨K, hx, hk, hc'⟩ := h x
    refine ⟨K ∪ L, insert_subset (.inl hx) (hs.trans subset_union_right), hk.union hl, ?_⟩
    rw [nhdsSet_union]
    infer_instance

/-- Submaximality suffices to pass from the pointwise condition to countable type. -/
theorem SubmaximalSpace.countableType (h : SubmaximalSpace X) (hp : PointwiseCountableType X) :
    CountableTypeSpace X := by
  intro K hk
  let I := {x ∈ K | IsOpen ({x} : Set X)}
  have ho : IsOpen I := isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨{x}, singleton_subset_iff.mpr hx, hx.2, rfl⟩
  have hf : (K \ I).Finite :=
    h.finite_nonisolated hk sdiff_subset fun _ hx hopen ↦ hx.2 ⟨hx.1, hopen⟩
  obtain ⟨L, hs, hl, hc⟩ := finite_witness hp hf
  refine ⟨K ∪ L, subset_union_left, hk.union hl, ?_⟩
  have he : K ∪ L = I ∪ L := by
    ext x
    simp only [mem_union]
    have h₁ : x ∈ I → x ∈ K := fun hx ↦ hx.1
    have h₂ : x ∈ K → x ∉ I → x ∈ L := fun hx hy ↦ hs ⟨hx, hy⟩
    tauto
  rw [he, nhdsSet_union, ho.nhdsSet_eq]
  infer_instance

end TopologyByExample
