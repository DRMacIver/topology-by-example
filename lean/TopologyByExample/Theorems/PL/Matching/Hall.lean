/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Matching.Bounds
public import TopologyByExample.Theorems.PL.Matching.Pairing
public import TopologyByExample.Theorems.PL.Realization.Faces

/-!
# A perfect matching on nonempty faces of a three-dimensional complex

Apply Hall's theorem to the partition by parity of dimension. Every matched pair forms
a cover in the face poset, so the corresponding edges in the barycentric subdivision
are pairwise disjoint.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

variable {V : Type*} [Finite V] {K : PreAbstractSimplicialComplex V}

namespace Matching

/-- Distinct ranks of the same complex are disjoint. -/
theorem disjoint_cells {m n : ℕ} (h : m ≠ n) : Disjoint (cells K m) (cells K n) :=
  disjoint_left.mpr fun _ hx hy ↦ h ((mem_cells.mp hx).2.symm.trans (mem_cells.mp hy).2)

omit [Finite V] in
private theorem card_split {A B C : Finset (Finset V)} [DecidableEq V]
    (h : A ⊆ B ∪ C) (hd : Disjoint B C) :
    #A = #(A ∩ B) + #(A ∩ C) := by
  rw [← card_union_of_disjoint (hd.mono inter_subset_right inter_subset_right),
    ← inter_union_distrib_left, inter_eq_left.mpr h]

private theorem cover_of_cells {s t : Finset V} {n : ℕ} (hs : s ∈ cells K n)
    (ht : t ∈ cells K (n + 1)) (hst : s ⊆ t) : s ⋖ t := by
  classical
  rw [covBy_iff_card_sdiff_eq_one, card_sdiff_of_subset hst, (mem_cells.mp hs).2,
    (mem_cells.mp ht).2]
  exact ⟨hst, Nat.add_sub_cancel_left _ _⟩

namespace ThreeCounts

variable [DecidableEq V]

private theorem hall_union (h : ThreeCounts K) {A B : Finset (Finset V)}
    (hA : A ⊆ cells K 1 ∪ cells K 3) (hB : B ⊆ cells K 2 ∪ cells K 4)
    (hab : ∀ a ∈ A, ∀ b ∈ cells K 2 ∪ cells K 4, a ⋖ b ∨ b ⋖ a → b ∈ B) :
    #A ≤ #B := by
  rw [card_split hA (disjoint_cells (by decide)), card_split hB (disjoint_cells (by decide))]
  refine h.hall inter_subset_right inter_subset_right inter_subset_right inter_subset_right ?_ ?_ ?_
  · intro a ha c hc hac
    obtain ⟨haA, ha1⟩ := mem_inter.mp ha
    exact mem_inter.mpr ⟨hab a haA c (mem_union_left _ hc)
      (.inl (cover_of_cells ha1 hc hac)), hc⟩
  · intro b hb c hc hcb
    obtain ⟨hbA, hb3⟩ := mem_inter.mp hb
    exact mem_inter.mpr ⟨hab b hbA c (mem_union_left _ hc)
      (.inr (cover_of_cells hc hb3 hcb)), hc⟩
  · intro b hb d hd hbd
    obtain ⟨hbA, hb3⟩ := mem_inter.mp hb
    exact mem_inter.mpr ⟨hab b hbA d (mem_union_right _ hd)
      (.inl (cover_of_cells hb3 hd hbd)), hd⟩

end ThreeCounts

end Matching

open Matching

/-- Under the local counting bounds in dimension three, the nonempty faces pair off,
each with a face covering it or one which it covers. -/
theorem exists_face_matching (K : PreAbstractSimplicialComplex V) (h : ThreeCounts K) :
    ∃ m : K.faces → K.faces, Function.Involutive m ∧ ∀ i, i ⋖ m i ∨ m i ⋖ i := by
  classical
  let L := cells K 1 ∪ cells K 3
  let R := cells K 2 ∪ cells K 4
  have he : #L = #R := by
    rw [card_union_of_disjoint (disjoint_cells (K := K) (m := 1) (n := 3) (by decide)),
      card_union_of_disjoint (disjoint_cells (K := K) (m := 2) (n := 4) (by decide))]
    exact h.balanced
  have hp (s : Finset V) : s ∈ K.faces ↔ s ∈ L ∨ s ∈ R := by
    change s ∈ K ↔ _
    simp only [L, R, mem_union, mem_cells, ← and_or_left]
    refine ⟨fun hs ↦ ⟨hs, ?_⟩, And.left⟩
    have := card_pos.mpr (face_nonempty hs)
    have := h.rank s hs
    omega
  have hd : Disjoint L R := by
    refine disjoint_left.mpr fun s hl hr ↦ ?_
    simp only [L, R, mem_union, mem_cells, ← and_or_left] at hl hr
    omega
  obtain ⟨e, he⟩ := exists_equiv_of_hall (fun s t ↦ s ⋖ t ∨ t ⋖ s) he
    (fun _ hA _ hB ↦ h.hall_union hA hB)
  obtain ⟨m, hm, hrel⟩ := exists_involution_of_equiv (· ⋖ ·) hp hd e he
  exact ⟨m, hm, fun i ↦ (hrel i).imp face_covBy_iff.mpr face_covBy_iff.mpr⟩

end TopologyByExample.PL
