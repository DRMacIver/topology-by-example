/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Choosing points near a compact subset of a semiregular space

The traces of regular open sets on a dense subset determine them.
Finite lists of such sets suffice to approximate the compact set from outside.
Assign each list to a different member of the family and choose a point there.

This file was written by Codex (OpenAI GPT-6) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.NetworkMultiplicity

universe u

/-- If each of sufficiently many sets accumulates on a compact set, one can
select one point from each set so that the image still accumulates there.
The point of contact may depend on the set. -/
theorem compact_transversal {X ι : Type u} [TopologicalSpace X] [h : SemiregularSpace X]
    {D K : Set X} (hd : Dense D) (hK : IsCompact K) (hι : 2 ^ #D ≤ #ι)
    [Infinite ι] (A : ι → Set X) (ha : ∀ i, (K ∩ closure (A i)).Nonempty) :
    ∃ s : ι → X, (∀ i, s i ∈ A i) ∧ (K ∩ closure (range s)).Nonempty := by
  classical
  let B := {U : Set X | IsRegularOpen U}
  have hb : #(Finset B) ≤ #ι := by
    by_cases hi : Infinite B
    · rw [mk_finset_of_infinite]
      exact (regular_open_bound hd).trans hι
    · have : Finite B := not_infinite_iff_finite.mp hi
      exact mk_le_aleph0.trans (aleph0_le_mk ι)
  obtain ⟨e⟩ : Nonempty (Finset B ↪ ι) := hb
  let W (t : Finset B) : Set X := ⋃ b ∈ t, b.val
  let V (t : Finset B) : Set X := if K ⊆ W t then W t else Set.univ
  let U : ι → Set X := Function.extend e V (fun _ ↦ Set.univ)
  have hu (i : ι) : IsOpen (U i) ∧ K ⊆ U i := by
    by_cases hi : ∃ t, e t = i
    · obtain ⟨t, rfl⟩ := hi
      rw [show U (e t) = V t from e.injective.extend_apply _ _ _]
      dsimp only [V]
      split
      · exact ⟨isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ b.property.isOpen, by assumption⟩
      · exact ⟨isOpen_univ, subset_univ _⟩
    · rw [show U i = Set.univ from Function.extend_apply' (f := e) V (fun _ ↦ Set.univ) i hi]
      exact ⟨isOpen_univ, subset_univ _⟩
  have hex (i : ι) : ∃ x, x ∈ U i ∧ x ∈ A i := by
    obtain ⟨x, hx, hcl⟩ := ha i
    exact mem_closure_iff.mp hcl _ (hu i).1 ((hu i).2 hx)
  choose s hs using hex
  refine ⟨s, fun i ↦ (hs i).2, ?_⟩
  by_contra hn
  have hopen : IsOpen (closure (range s))ᶜ := isClosed_closure.isOpen_compl
  let J := {b : B // b.val ⊆ (closure (range s))ᶜ}
  have hcov : K ⊆ ⋃ j : J, j.val.val := by
    intro x hx
    have hx' : x ∈ (closure (range s))ᶜ := fun hcl ↦ hn ⟨x, hx, hcl⟩
    obtain ⟨b, hb, hxb, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hx' hopen
    exact mem_iUnion.mpr ⟨⟨⟨b, hb⟩, hsub⟩, hxb⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun j : J ↦ j.val.val)
    (fun j ↦ j.val.property.isOpen) hcov
  let p : Finset B := t.image Subtype.val
  have hp : K ⊆ W p := by
    intro x hx
    obtain ⟨j, hj, hxb⟩ := mem_iUnion₂.mp (ht hx)
    exact mem_iUnion₂.mpr ⟨j.val, Finset.mem_image.mpr ⟨j, hj, rfl⟩, hxb⟩
  have hs' := (hs (e p)).1
  rw [show U (e p) = V p from e.injective.extend_apply _ _ _,
    show V p = W p from ite_eq_left hp] at hs'
  obtain ⟨b, hbp, hx⟩ := mem_iUnion₂.mp hs'
  obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hbp
  exact j.property hx (subset_closure (mem_range_self (e p)))

end TopologyByExample.NetworkMultiplicity
