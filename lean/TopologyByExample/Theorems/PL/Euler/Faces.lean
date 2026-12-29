/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Euler.Boolean
public import TopologyByExample.Theorems.PL.Matching.Base

/-!
# Alternating cell counts from the face order

Regroup the alternating sum of faces by cardinality. The same calculation
determines the Euler number of the strict comparability set at a face,
up to sign, from the face numbers of its link.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open FiniteT0 Matching

variable {V : Type*} [Finite V] {K : PreAbstractSimplicialComplex V} {n : ℕ}

/-- The empty face does not occur in a pre-abstract simplicial complex. -/
@[simp] theorem Matching.cells_zero (K : PreAbstractSimplicialComplex V) : cells K 0 = ∅ := by
  refine eq_empty_iff_forall_notMem.mpr fun s hs ↦ ?_
  obtain ⟨hs, hc⟩ := mem_cells.mp hs
  exact (face_nonempty hs).ne_empty (card_eq_zero.mp hc)

/-- The number of faces of a given size can be computed on the face type. -/
theorem Matching.card_filter_faces (K : PreAbstractSimplicialComplex V)
    [Fintype K.faces] (k : ℕ) :
    #(univ.filter fun p : K.faces ↦ p.val.card = k) = #(cells K k) := by
  refine card_bij (fun p _ ↦ p.val) ?_ ?_ ?_
  · exact fun p hp ↦ mem_cells.mpr ⟨p.property, (mem_filter.mp hp).2⟩
  · exact fun _ _ _ _ h ↦ Subtype.ext h
  · intro s hs
    obtain ⟨hs, hc⟩ := mem_cells.mp hs
    exact ⟨⟨s, hs⟩, mem_filter.mpr ⟨mem_univ _, hc⟩, rfl⟩

/-- Signed chain count of the face poset in terms of the numbers of simplices. -/
theorem chainSum_faces_eq_sum_cells [Fintype K.faces] (h : ∀ s ∈ K, s.card ≤ n) :
    chainSum (· ≤ ·) (univ : Finset K.faces) =
      1 + ∑ k ∈ range (n + 1), (-1 : ℤ) ^ k * #(cells K k) := by
  rw [chainSum_faces]
  congr 1
  trans ∑ k ∈ range (n + 1), ∑ p : K.faces with p.val.card = k, (-1 : ℤ) ^ p.val.card
  · refine (sum_fiberwise_of_maps_to ?_ _).symm
    exact fun p _ ↦ mem_range.mpr (Nat.lt_succ_of_le (h _ p.property))
  refine sum_congr rfl fun k _ ↦ ?_
  have he : ∑ p : K.faces with p.val.card = k, (-1 : ℤ) ^ p.val.card =
      ∑ _p : K.faces with _p.val.card = k, (-1 : ℤ) ^ k := by
    exact sum_congr rfl fun _ hp ↦ congrArg ((-1 : ℤ) ^ ·) (mem_filter.mp hp).2
  rw [he, sum_const, card_filter_faces, nsmul_eq_mul, mul_comm]

variable [DecidableEq V]

/-- The strict comparability poset has signed chain count equal to that of
the link, times the signed chain count of the proper subfaces. -/
theorem chainSum_comparables (p : K.faces)
    [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)] [Fintype (link K p.val).faces] :
    chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)) =
      -(-1 : ℤ) ^ p.val.card * chainSum (· ≤ ·) (univ : Finset (link K p.val).faces) := by
  classical
  let := Fintype.ofFinite K.faces
  rw [chainSum_Iio_union_Ioi, chainSum_Iio_face, chainSum_orderIso (linkOrderIso K p)]

omit [Finite V] in
/-- The rank bound on a complex bounds the rank of a link. -/
theorem rank_link_of_rank (hr : ∀ s ∈ K, s.card ≤ n) (p : Finset V) :
    ∀ t ∈ link K p, t.card ≤ n - p.card := by
  intro t ht
  obtain ⟨_, hd, hu⟩ := mem_link.mp ht
  have h := hr _ hu
  rw [card_union_of_disjoint hd.symm] at h
  omega

/-- Alternating face sum for the link of a face, computed through the
strict comparability poset at that face. -/
theorem chainSum_comparables_eq_sum_cells (hr : ∀ s ∈ K, s.card ≤ n) (p : K.faces)
    [Fintype ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)] :
    chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p ∪ Set.Ioi p : Set K.faces)) =
      -(-1 : ℤ) ^ p.val.card *
        (1 + ∑ k ∈ range (n - p.val.card + 1), (-1 : ℤ) ^ k * #(cells (link K p.val) k)) := by
  let := Fintype.ofFinite (link K p.val).faces
  rw [chainSum_comparables, chainSum_faces_eq_sum_cells (rank_link_of_rank hr p.val)]

end TopologyByExample.PL
